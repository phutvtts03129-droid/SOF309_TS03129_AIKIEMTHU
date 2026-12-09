package filter;

import java.io.IOException;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.FilterConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.User;

@WebFilter(urlPatterns = {"/admin", "/admin/*", "/nhan-vien", "/nhan-vien/*"})
public class RoleFilter implements Filter {

    @Override public void init(FilterConfig fc) {}
    @Override public void destroy() {}

    @Override
    public void doFilter(ServletRequest rq, ServletResponse rs, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) rq;
        HttpServletResponse res = (HttpServletResponse) rs;

        HttpSession s = req.getSession(false);
        User u = (s == null) ? null : (User) s.getAttribute("currentUser");
        if (u == null) {
            res.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String role = (u.getRole() == null) ? "CUSTOMER" : u.getRole().trim().toUpperCase();

        // BUG-12: EMPLOYEE cung vao duoc khu /admin (dung ra chi ADMIN)
        boolean ok = req.getServletPath().startsWith("/admin")
                ? (role.equals("ADMIN") || role.equals("EMPLOYEE"))
                : (role.equals("ADMIN") || role.equals("EMPLOYEE"));

        if (!ok) {
            // Khong du quyen -> dua ve trang nguoi dung
            res.sendRedirect(req.getContextPath() + "/trang-chu");
            return;
        }
        chain.doFilter(rq, rs);
    }
}