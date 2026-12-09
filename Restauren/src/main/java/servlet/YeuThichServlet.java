package servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

import dao.YeuThichDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.SanPham;

@WebServlet("/yeu-thich")
public class YeuThichServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private YeuThichDAO yeuThichDAO;

    @Override
    public void init() throws ServletException {
        yeuThichDAO = new YeuThichDAO();
    }

    private Integer getCurrentCustomerId(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session == null) return null;
        for (String attr : new String[]{"khachHang", "customer", "user", "currentUser", "account", "taiKhoan"}) {
            Object obj = session.getAttribute(attr);
            Integer maKH = yeuThichDAO.resolveMaKhachHang(obj);
            if (maKH != null) return maKH;
        }
        return null;
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        Integer maKH = getCurrentCustomerId(request);
        String mode = request.getParameter("mode");

        // Nếu gọi ?mode=json -> trả về danh sách ID yêu thích để đồng bộ icon trái tim ở trang chủ/chi tiết
        if ("json".equalsIgnoreCase(mode)) {
            response.setContentType("application/json;charset=UTF-8");
            PrintWriter out = response.getWriter();
            if (maKH == null) {
                out.print("{\"loggedIn\":false,\"ids\":[]}");
                return;
            }
            List<Integer> ids = yeuThichDAO.getFavoriteIds(maKH);
            out.print("{\"loggedIn\":true,\"ids\":" + ids.toString() + "}");
            return;
        }

        // Mặc định mở trang danh sách sản phẩm yêu thích
        if (maKH != null) {
            List<SanPham> dsYeuThich = yeuThichDAO.getFavoriteProducts(maKH);
            request.setAttribute("dsYeuThich", dsYeuThich);
            request.setAttribute("loggedIn", true);
        } else {
            request.setAttribute("loggedIn", false);
        }
        request.getRequestDispatcher("/home/yeu-thich.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json;charset=UTF-8");
        PrintWriter out = response.getWriter();

        Integer maKH = getCurrentCustomerId(request);
        if (maKH == null) {
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            out.print("{\"ok\":false,\"needLogin\":true,\"message\":\"Vui lòng đăng nhập để lưu sản phẩm yêu thích!\"}");
            return;
        }

        String action = request.getParameter("action");
        String idStr = request.getParameter("maSP");
        if (idStr == null || idStr.trim().isEmpty()) {
            out.print("{\"ok\":false,\"message\":\"Thiếu mã sản phẩm\"}");
            return;
        }

        int maSP = Integer.parseInt(idStr.trim());
        boolean liked;
        if ("remove".equalsIgnoreCase(action)) {
            yeuThichDAO.removeFavorite(maKH, maSP);
            liked = false;
        } else {
            liked = yeuThichDAO.toggleFavorite(maKH, maSP);
        }

        List<Integer> ids = yeuThichDAO.getFavoriteIds(maKH);
        out.print("{\"ok\":true,\"liked\":" + liked + ",\"count\":" + ids.size() + ",\"ids\":" + ids.toString() + "}");
    }
}