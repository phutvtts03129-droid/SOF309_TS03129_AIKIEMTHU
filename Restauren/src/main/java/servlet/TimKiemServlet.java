package servlet;

import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.List;

import dao.SanPhamDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.SanPham;

@WebServlet("/tim-kiem")
public class TimKiemServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        String q = req.getParameter("q");
        q = (q == null) ? "" : q.trim();

        boolean ajax = "fetch".equals(req.getHeader("X-Requested-With"));

        // Truy cập thẳng /tim-kiem?q=... (không qua AJAX) -> đưa về trang chủ,
        // trang chủ sẽ tự tìm và hiện kết quả ngay trên đó.
        if (!ajax) {
            resp.sendRedirect(req.getContextPath() + "/trang-chu?q="
                    + URLEncoder.encode(q, StandardCharsets.UTF_8));
            return;
        }

        List<SanPham> danhSach = new SanPhamDAO().timKiemSanPham(q);

        req.setAttribute("tuKhoa", q);
        req.setAttribute("danhSachSanPham", danhSach);

        resp.setContentType("text/html;charset=UTF-8");
        req.getRequestDispatcher("/home/tim-kiem.jsp").forward(req, resp);
    }
}