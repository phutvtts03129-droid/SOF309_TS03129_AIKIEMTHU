package servlet;

import java.io.IOException;

import dao.BaoCaoDoanhThuDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.User;

@WebServlet("/admin/bao-cao")
public class BaoCaoDoanhThuServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private final BaoCaoDoanhThuDAO baoCaoDAO = new BaoCaoDoanhThuDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        HttpSession session = req.getSession(false);
        Object userObj = (session != null) ? session.getAttribute("currentUser") : null;
        if (userObj == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        if (userObj instanceof User) {
            User u = (User) userObj;
            try {
                var m = u.getClass().getMethod("getRole");
                Object role = m.invoke(u);
                if (role != null && !"ADMIN".equalsIgnoreCase(role.toString())) {
                    resp.sendRedirect(req.getContextPath() + "/");
                    return;
                }
            } catch (Exception ignored) {
            }
        }

        req.setAttribute("report", baoCaoDAO.layBaoCao());
        req.getRequestDispatcher("/admin/bao-cao-doanh-thu.jsp").forward(req, resp);
    }
}