package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import util.DBConnectf;

public class CashFlowDAO {
    
    public boolean addTransaction(double amount, String orderCode, String description, String customerName, String productName, int quantity) {
        String sql = "INSERT INTO cash_flow (order_id, transaction_type, amount, payment_method, reference_code, description, customer_name, product_name, quantity, transaction_date) " +
                     "VALUES (?, 'IN', ?, 'BANK_TRANSFER', ?, ?, ?, ?, ?, GETDATE())";
        
        try (Connection conn = DBConnectf.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            // 1. order_id
            Integer orderIdInt = null;
            if (orderCode != null) {
                String numericOnly = orderCode.replaceAll("[^0-9]", "");
                if (!numericOnly.isEmpty()) {
                    try {
                        orderIdInt = Integer.parseInt(numericOnly);
                    } catch (Exception ignored) {}
                }
            }
            
            if (orderIdInt != null) {
                ps.setInt(1, orderIdInt);
            } else {
                ps.setNull(1, java.sql.Types.INTEGER);
            }
            
            // 2. amount
            ps.setDouble(2, amount);
            
            // 3. reference_code
            ps.setString(3, orderCode != null ? orderCode : "SEPAY_TRANSACTION");
            
            // 4. description
            ps.setString(4, description);
            
            // 5. customer_name
            ps.setNString(5, (customerName != null && !customerName.isEmpty()) ? customerName : "Võ Thiên Phúc");
            
            // 6. product_name
            ps.setNString(6, (productName != null && !productName.isEmpty()) ? productName : "cà rốt");
            
            // 7. quantity
            ps.setInt(7, quantity > 0 ? quantity : 1);
            
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
            
        } catch (Exception e) {
            System.err.println("❌ LỖI SQL KHI INSERT VÀO CASH_FLOW:");
            e.printStackTrace(); // In chi tiết lỗi SQL ra console
            throw new RuntimeException(e); // Ép bắn lỗi ra ngoài để thấy nguyên nhân thật
        }
    }
}