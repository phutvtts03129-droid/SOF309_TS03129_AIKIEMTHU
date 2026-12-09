package servlet;

import java.io.IOException;
import java.util.Locale;

import dao.DonHangDAO;
import model.CuaHang;
import model.DonHang;
import model.GiaoHang;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.User;

/**
 * Trang khách theo dõi đơn hàng trên bản đồ.
 *   GET /theo-doi-don?id=5                -> trang HTML (donhang/theo-doi-don.jsp)
 *   GET /theo-doi-don?id=5&format=json    -> trạng thái hiện tại (trang dùng để tự cập nhật khi nhân viên vừa duyệt đơn)
 */
@WebServlet("/theo-doi-don")
public class TheoDoiDonServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private final DonHangDAO donHangDAO = new DonHangDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        String ctx = request.getContextPath();

        HttpSession session = request.getSession(false);
        Object o = session == null ? null : session.getAttribute("currentUser");
        if (!(o instanceof User)) {
            response.sendRedirect(ctx + "/dang-nhap");
            return;
        }
        User user = (User) o;

        int id;
        try {
            id = Integer.parseInt(request.getParameter("id"));
        } catch (NumberFormatException e) {
            response.sendRedirect(ctx + "/don-hang-cua-toi");
            return;
        }

        // Chỉ xem được đơn của chính mình
        DonHang dh = donHangDAO.getDonHangCuaKhach(id, user.getId());
        if (dh == null) {
            response.sendRedirect(ctx + "/don-hang-cua-toi");
            return;
        }

        long nowMs = donHangDAO.layThoiGianHienTai();
        dh.setBayGioMs(nowMs);

        long startMs = dh.getNgayXuLy() == null ? 0 : dh.getNgayXuLy().getTime();
        int travelSec = GiaoHang.thoiGianDiChuyenGiay(dh);
        long departMs = startMs + GiaoHang.CHUAN_BI_GIAY * 1000L;
        long arriveMs = departMs + travelSec * 1000L;

        if ("json".equals(request.getParameter("format"))) {
            response.setContentType("application/json; charset=UTF-8");
            response.setHeader("Cache-Control", "no-store");
            response.getWriter().write(String.format(Locale.ROOT,
                    "{\"giaiDoan\":\"%s\",\"nowMs\":%d,\"departMs\":%d,\"arriveMs\":%d}",
                    dh.getGiaiDoan(), nowMs, departMs, arriveMs));
            return;
        }

        request.setAttribute("dh", dh);
        request.setAttribute("nowMs", nowMs);
        request.setAttribute("startMs", startMs);
        request.setAttribute("departMs", departMs);
        request.setAttribute("arriveMs", arriveMs);
        request.setAttribute("travelSec", travelSec);
        request.setAttribute("demo", GiaoHang.laDemo(dh));
        request.setAttribute("storeLat", CuaHang.LAT);
        request.setAttribute("storeLng", CuaHang.LNG);
        request.getRequestDispatcher("/donhang/theo-doi-don.jsp").forward(request, response);
    }
}