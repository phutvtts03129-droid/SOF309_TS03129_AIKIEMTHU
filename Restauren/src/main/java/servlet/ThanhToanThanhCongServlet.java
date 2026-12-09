package servlet;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/thanh-toan-thanh-cong")
public class ThanhToanThanhCongServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String maDon = request.getParameter("maDon");
        request.setAttribute("maDon", maDon);
        request.setAttribute("successMsg", "Thanh toán chuyển khoản thành công và đã tự động tạo đơn hàng!");
        request.getRequestDispatcher("/ThanhToan/thanh-toan.jsp").forward(request, response);
    }
}