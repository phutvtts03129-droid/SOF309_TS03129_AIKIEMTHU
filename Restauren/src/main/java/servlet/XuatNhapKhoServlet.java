package servlet;

import java.io.IOException;
import java.util.Collections;
import java.util.List;

import dao.PhieuKhoDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import dao.PhieuKhoDAO.PhieuKhoItem;
import model.User;

@WebServlet("/admin/xuat-nhap-kho")
public class XuatNhapKhoServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private final PhieuKhoDAO phieuKhoDAO = new PhieuKhoDAO();

    private boolean laAdmin(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        HttpSession session = req.getSession(false);
        Object userObj = (session != null) ? session.getAttribute("currentUser") : null;
        if (userObj == null) {
            resp.sendRedirect(req.getContextPath() + "/dang-nhap");
            return false;
        }
        if (userObj instanceof User) {
            User u = (User) userObj;
            // Nếu lớp User có getRole() hoặc getVaiTro(), kiểm tra quyền ADMIN tại đây
            try {
                var m = u.getClass().getMethod("getRole");
                Object role = m.invoke(u);
                if (role != null && !"ADMIN".equalsIgnoreCase(role.toString())) {
                    resp.sendRedirect(req.getContextPath() + "/trang-chu");
                    return false;
                }
            } catch (Exception ignored) {
                // Nếu User chưa có getRole() thì bỏ qua hoặc chỉnh theo tên getter quyền của ông
            }
        }
        return true;
    }

    private void napDuLieuTrang(HttpServletRequest req) {
        try {
            List<PhieuKhoItem> danhSachPhieu = phieuKhoDAO.layDanhSachPhieu("");
            req.setAttribute("danhSachPhieu", danhSachPhieu);
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("danhSachPhieu", Collections.emptyList());
            req.setAttribute("errorMsg", "Không tải được lịch sử phiếu kho: " + e.getMessage());
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        if (!laAdmin(req, resp)) {
            return;
        }

        napDuLieuTrang(req);
        req.getRequestDispatcher("/admin/xuat-nhap-kho.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        if (!laAdmin(req, resp)) {
            return;
        }

        String loaiPhieu = req.getParameter("loaiPhieu");
        String nhaVuon = req.getParameter("nhaVuon");
        String nguoiThucHien = req.getParameter("nguoiThucHien");
        String ghiChu = req.getParameter("ghiChu");

        try {
            int maSanPham = Integer.parseInt(req.getParameter("maSanPham"));
            int soLuong = Integer.parseInt(req.getParameter("soLuong"));
            double donGia = Double.parseDouble(req.getParameter("donGia"));

            phieuKhoDAO.taoPhieuKho(loaiPhieu, nhaVuon, nguoiThucHien, ghiChu, maSanPham, soLuong, donGia);
            resp.sendRedirect(req.getContextPath() + "/admin/xuat-nhap-kho?msg=success");
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("errorMsg", e.getMessage());
            napDuLieuTrang(req);
            req.getRequestDispatcher("/admin/xuat-nhap-kho.jsp").forward(req, resp);
        }
    }
}