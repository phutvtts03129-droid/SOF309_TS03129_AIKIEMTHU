package servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import util.DBConnectf;

@WebServlet("/api/check-payment") 
public class CheckLatestTransactionServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        response.setContentType("application/json;charset=UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        // Lấy orderCode từ trang thanh-toan.jsp gửi lên (ví dụ: ?orderCode=DH12345)
        String orderCode = request.getParameter("orderCode");
        
        // Câu lệnh SQL: Lọc đúng giao dịch chứa mã đơn hàng hoặc lấy giao dịch mới nhất khớp nội dung
        String sql = "SELECT TOP 1 transaction_id, amount, reference_code, description, customer_name, product_name, quantity " +
                     "FROM cash_flow " +
                     "WHERE (? IS NULL OR reference_code LIKE ? OR description LIKE ?) " +
                     "ORDER BY transaction_id DESC";
        
        try (Connection conn = DBConnectf.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            if (orderCode != null && !orderCode.trim().isEmpty()) {
                ps.setString(1, orderCode);
                ps.setString(2, "%" + orderCode + "%");
                ps.setString(3, "%" + orderCode + "%");
            } else {
                ps.setNull(1, java.sql.Types.VARCHAR);
                ps.setString(2, "");
                ps.setString(3, "");
            }
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    int id = rs.getInt("transaction_id");
                    double amount = rs.getDouble("amount");
                    String refCode = rs.getString("reference_code");
                    String desc = rs.getString("description");
                    String customer = rs.getString("customer_name");
                    String product = rs.getString("product_name");
                    int qty = rs.getInt("quantity");
                    
                    String safeRef = (refCode != null && !refCode.trim().isEmpty()) ? refCode.trim() : "DH_MOI";
                    String safeDesc = (desc != null) ? desc.replaceAll("[\"\\\n\r]", " ") : "";
                    String safeCustomer = (customer != null && !customer.trim().isEmpty()) ? customer.trim() : "Khách hàng";
                    String safeProduct = (product != null && !product.trim().isEmpty()) ? product.trim() : "Nông sản sạch";
                    int safeQty = (qty > 0) ? qty : 1;
                    
                    String json = String.format(
                        "{\"status\": \"SUCCESS\", \"transactionId\": %d, \"amount\": %.2f, \"orderId\": \"%s\", \"description\": \"%s\", \"customerName\": \"%s\", \"productName\": \"%s\", \"quantity\": %d}",
                        id, amount, safeRef, safeDesc, safeCustomer, safeProduct, safeQty
                    );
                    
                    response.getWriter().write(json);
                    return;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        // Nếu chưa có giao dịch khớp với mã đơn hàng này
        response.getWriter().write("{\"status\": \"PENDING\", \"transactionId\": 0}");
    }
}