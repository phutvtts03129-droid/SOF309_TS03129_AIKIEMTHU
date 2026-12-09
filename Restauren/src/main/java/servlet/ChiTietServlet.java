package servlet;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.SanPham;
import dao.SanPhamDAO;

@WebServlet("/chi-tiet")
public class ChiTietServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    /** Số sản phẩm liên quan hiển thị (lưới 4 cột nên dùng 4 hoặc 8). */
    private static final int SO_LIEN_QUAN = 4;

    private SanPhamDAO sanPhamDAO;

    @Override
    public void init() throws ServletException {
        sanPhamDAO = new SanPhamDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String idParam = request.getParameter("id");
        if (idParam == null || idParam.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/trang-chu");
            return;
        }

        try {
            int id = Integer.parseInt(idParam.trim());
            SanPham sp = sanPhamDAO.getSanPhamById(id);

            if (sp == null) {
                response.sendRedirect(request.getContextPath() + "/trang-chu");
                return;
            }

            // Sản phẩm liên quan: ưu tiên cùng danh mục, thiếu thì bù bằng hàng nổi bật / bán chạy
            List<SanPham> lienQuan =
                    sanPhamDAO.getSanPhamLienQuan(sp.getId(), sp.getDanhMucId(), SO_LIEN_QUAN);

            request.setAttribute("sp", sp);
            request.setAttribute("sanPhamLienQuan", lienQuan); // tên JSP đang đọc

            request.getRequestDispatcher("/home/chi-tiet.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/trang-chu");
        }
    }
}