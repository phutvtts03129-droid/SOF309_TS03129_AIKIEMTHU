package servlet;

import java.io.IOException;
import java.sql.SQLException;

import dao.ThanhToanDAO;
import model.CuaHang;
import model.GiaoHang;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import dao.PhieuKhoDAO;
import model.User;

@WebServlet("/thanh-toan")
public class ThanhToanServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ThanhToanDAO thanhToanDAO;
    private PhieuKhoDAO phieuKhoDAO;

    @Override
    public void init() throws ServletException {
        thanhToanDAO = new ThanhToanDAO();
        phieuKhoDAO = new PhieuKhoDAO();
    }

    /** Gửi tọa độ cửa hàng cho trang thanh-toan.jsp để vẽ bản đồ. */
    private void guiViTriCuaHang(HttpServletRequest request) {
        request.setAttribute("storeLat", CuaHang.LAT);
        request.setAttribute("storeLng", CuaHang.LNG);
    }

    private static Double toDouble(String s) {
        if (s == null || s.trim().isEmpty()) return null;
        try {
            double d = Double.parseDouble(s.trim());
            return (Double.isNaN(d) || Double.isInfinite(d)) ? null : d;
        } catch (NumberFormatException e) {
            return null;
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("currentUser");

        // Bat buoc dang nhap truoc khi thanh toan
        if (currentUser == null) {
            response.sendRedirect(request.getContextPath() + "/dang-nhap?redirect=/thanh-toan");
            return;
        }

        String spIdParam = request.getParameter("id");
        String soLuongParam = request.getParameter("soLuong");

        if (spIdParam == null || spIdParam.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/trang-chu");
            return;
        }

        try {
            int spId = Integer.parseInt(spIdParam);
            int soLuong = (soLuongParam != null && !soLuongParam.trim().isEmpty())
                    ? Math.max(1, Integer.parseInt(soLuongParam))
                    : 1;

            ThanhToanDAO.Mon mon = thanhToanDAO.findSanPham(spId);

            if (mon == null) {
                request.setAttribute("errorMsg", "San pham khong ton tai hoac da ngung kinh doanh!");
                response.sendRedirect(request.getContextPath() + "/trang-chu");
                return;
            }

            request.setAttribute("mon", mon);
            request.setAttribute("soLuong", soLuong);
            guiViTriCuaHang(request);
            request.getRequestDispatcher("/ThanhToan/thanh-toan.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/trang-chu");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("currentUser");

        if (currentUser == null) {
            response.sendRedirect(request.getContextPath() + "/dang-nhap");
            return;
        }

        String spIdParam = request.getParameter("spId");
        String soLuongParam = request.getParameter("soLuong");
        String tenNhan = request.getParameter("tenNhan");
        String sdt = request.getParameter("sdt");
        String diaChi = request.getParameter("diaChi");
        String ghiChu = request.getParameter("ghiChu");
        String phuongThuc = request.getParameter("phuongThuc");

        // Đọc thông tin yêu cầu xuất hóa đơn từ form khách hàng
        boolean xuatHoaDon = request.getParameter("xuatHoaDon") != null;

        int spId = 0;
        int soLuong = 1;
        try {
            spId = Integer.parseInt(spIdParam);
            soLuong = Math.max(1, Integer.parseInt(soLuongParam));
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/trang-chu");
            return;
        }

        ThanhToanDAO.Mon mon = thanhToanDAO.findSanPham(spId);
        if (mon == null) {
            request.setAttribute("errorMsg", "San pham khong con hop le tren he thong.");
            response.sendRedirect(request.getContextPath() + "/trang-chu");
            return;
        }

        // Kiem tra ton kho co ban truoc khi ghi nhan don
        if (soLuong > mon.tonKho) {
            request.setAttribute("errorMsg", "So luong dat vuot qua so luong con trong kho (" + mon.tonKho + ").");
            request.setAttribute("mon", mon);
            request.setAttribute("soLuong", mon.tonKho);
            guiViTriCuaHang(request);
            request.getRequestDispatcher("/ThanhToan/thanh-toan.jsp").forward(request, response);
            return;
        }

        // Kiem tra thong tin nguoi nhan
        if (tenNhan == null || tenNhan.trim().isEmpty() || sdt == null || !sdt.trim().matches("[0-9]{10}")
                || diaChi == null || diaChi.trim().isEmpty()) {
            request.setAttribute("errorMsg", "Vui lòng nhập đủ họ tên, số điện thoại (10 số) và địa chỉ giao hàng.");
            request.setAttribute("mon", mon);
            request.setAttribute("soLuong", soLuong);
            guiViTriCuaHang(request);
            request.getRequestDispatcher("/ThanhToan/thanh-toan.jsp").forward(request, response);
            return;
        }

        // Vi tri giao hang tren ban do (bat buoc de khach theo doi xe giao hang)
        Double viDo = toDouble(request.getParameter("viDo"));
        Double kinhDo = toDouble(request.getParameter("kinhDo"));
        boolean viTriHopLe = viDo != null && kinhDo != null
                && viDo >= 8 && viDo <= 24 && kinhDo >= 102 && kinhDo <= 110; // trong lanh tho Viet Nam
        if (!viTriHopLe) {
            request.setAttribute("errorMsg", "Vui lòng chọn địa điểm giao hàng trên bản đồ.");
            request.setAttribute("mon", mon);
            request.setAttribute("soLuong", soLuong);
            guiViTriCuaHang(request);
            request.getRequestDispatcher("/ThanhToan/thanh-toan.jsp").forward(request, response);
            return;
        }

        // Quang duong / thoi gian: lay tu ban do, neu thieu hoac vo ly thi tu tinh
        Double km = toDouble(request.getParameter("khoangCachKm"));
        Double phut = toDouble(request.getParameter("thoiGianPhut"));
        if (km == null || km <= 0 || km > 2000) {
            km = Math.round(GiaoHang.khoangCachKm(CuaHang.LAT, CuaHang.LNG, viDo, kinhDo) * 1.3 * 10) / 10.0;
        }
        int thoiGianPhut = (phut == null || phut <= 0 || phut > 10000)
                ? (int) Math.max(1, Math.round(km / GiaoHang.TOC_DO_KMH * 60))
                : (int) Math.round(phut);

        try {
            // Tao don hang qua Transaction trong ThanhToanDAO (đã tự trừ tồn kho SanPham)
            String maDon = thanhToanDAO.taoDonHang(
                    currentUser.getId(),
                    tenNhan.trim(),
                    sdt.trim(),
                    diaChi.trim(),
                    ghiChu,
                    phuongThuc,
                    mon,
                    soLuong,
                    viDo,
                    kinhDo,
                    km,
                    thoiGianPhut,
                    xuatHoaDon
            );

            // Ghi nhận phiếu XUAT vào lịch sử kho cho sản phẩm đặt
            if (mon.getSpId() != null) {
                double donGiaSo = mon.getGia() != null ? mon.getGia().doubleValue() : 0.0;
                phieuKhoDAO.ghiPhieuXuatDonHang(maDon, mon.getSpId(), soLuong, donGiaSo);
            }

            // Gui thong bao thanh cong cung ma don va forward thang ve lai trang thanh-toan.jsp
            request.setAttribute("successMsg", "Đặt hàng thành công! Đơn hàng của bạn đang được xử lý.");
            request.setAttribute("maDon", maDon);
            request.setAttribute("isSuccess", true);
            request.setAttribute("mon", mon);
            request.setAttribute("soLuong", soLuong);
            request.getRequestDispatcher("/ThanhToan/thanh-toan.jsp").forward(request, response);

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("errorMsg", "Loi he thong khi tao don hang: " + e.getMessage());
            request.setAttribute("mon", mon);
            request.setAttribute("soLuong", soLuong);
            guiViTriCuaHang(request);
            request.getRequestDispatcher("/ThanhToan/thanh-toan.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMsg", "Loi ghi phieu xuat kho: " + e.getMessage());
            request.setAttribute("mon", mon);
            request.setAttribute("soLuong", soLuong);
            guiViTriCuaHang(request);
            request.getRequestDispatcher("/ThanhToan/thanh-toan.jsp").forward(request, response);
        }
    }
}