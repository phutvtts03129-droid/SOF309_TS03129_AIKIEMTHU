package servlet;

import java.io.BufferedReader;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import util.DBConnectf;
import dao.ThanhToanDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/sepay-webhook") 
public class AgriculturalWebhookServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 1. Đọc JSON từ SePay gửi sang
        StringBuilder jsonBuffer = new StringBuilder();
        String line;
        try (BufferedReader reader = request.getReader()) {
            while ((line = reader.readLine()) != null) {
                jsonBuffer.append(line);
            }
        }
        
        String jsonData = jsonBuffer.toString();
        System.out.println("🟢 [AGRI-WEBHOOK] Nhận dữ liệu từ SePay: " + jsonData);
        
        // 2. Tách dữ liệu cơ bản từ JSON
        double amount = extractJsonNumber(jsonData, "transferAmount");
        if (amount == 0) amount = extractJsonNumber(jsonData, "amount");

        String content = extractJsonString(jsonData, "content");
        if (content.isEmpty()) content = extractJsonString(jsonData, "description");
        if (content.isEmpty()) content = "THANH TOAN DON NONG SAN";

        String referenceCode = extractJsonString(jsonData, "referenceCode");
        if (referenceCode.isEmpty()) referenceCode = "AGRI_" + System.currentTimeMillis();

        // Lấy mã đơn hàng (dò chữ DH hoặc lấy từ nội dung chuyển khoản)
        String orderCode = referenceCode;
        String[] words = content.split("\\s+");
        for (String w : words) {
            if (w.toUpperCase().contains("DH") || w.toUpperCase().contains("ORD")) {
                orderCode = w;
                break;
            }
        }

        // 3. THỰC HIỆN LƯU VÀO BẢNG CASH_FLOW (Dòng tiền)
        String sqlCashFlow = "INSERT INTO cash_flow (order_id, transaction_type, amount, payment_method, reference_code, description, customer_name, product_name, quantity, transaction_date) " +
                             "VALUES (?, 'IN', ?, 'BANK_TRANSFER', ?, ?, ?, ?, ?, GETDATE())";

        Integer orderIdInt = null;
        String numericOnly = orderCode.replaceAll("[^0-9]", "");
        if (!numericOnly.isEmpty()) {
            try { orderIdInt = Integer.parseInt(numericOnly); } catch (Exception ignored) {}
        }

        try (Connection conn = DBConnectf.getConnection();
             PreparedStatement ps = conn.prepareStatement(sqlCashFlow)) {
            
            if (orderIdInt != null) {
                ps.setInt(1, orderIdInt);
            } else {
                ps.setNull(1, java.sql.Types.INTEGER);
            }

            ps.setDouble(2, amount);
            ps.setString(3, orderCode);
            ps.setString(4, content);
            ps.setNString(5, "Khách hàng nông sản");
            ps.setNString(6, "Nông sản sạch");
            ps.setInt(7, 1);

            ps.executeUpdate();
            System.out.println("✅ [SUCCESS] Đã ghi nhận dòng tiền vào bảng cash_flow!");

        } catch (Exception e) {
            System.err.println("❌ [ERROR LỖI SQL CASH_FLOW]:");
            e.printStackTrace();
        }

        // 4. KÍCH HOẠT TỰ ĐỘNG TẠO ĐƠN HÀNG VÀ TRỪ KHO (GỌI THẤT THOÁT / THANHTOANDAO)
        // Nếu trong nội dung chuyển khoản có chứa mã sản phẩm hoặc thông tin mua hàng, 
        // ta có thể tự động gọi ThanhToanDAO để sinh đơn hàng chính thức vào bảng DonHang và trừ kho.
        try {
            ThanhToanDAO thanhToanDAO = new ThanhToanDAO();
            
            // Tìm kiếm sản phẩm mặc định hoặc sản phẩm liên quan để tự động tạo đơn hoàn chỉnh
            // (Ở đây mẫu lấy sản phẩm đầu tiên hoặc sản phẩm ID = 1 nếu khách thanh toán chuyển khoản nhanh)
            ThanhToanDAO.Mon mon = thanhToanDAO.findSanPham(1); // Hoặc lấy sản phẩm tương ứng
            
            if (mon != null) {
                int defaultKhachId = 1; // Khách hàng mặc định mua hàng online
                String tenNhan = "Khách hàng SePay";
                String sdt = "0900000000";
                String diaChi = "Giao theo yêu cầu chuyển khoản SePay";
                String ghiChu = "Tự động tạo đơn từ SePay - Ref: " + referenceCode;
                
                // Gọi hàm taoDonHang có sẵn trong ThanhToanDAO để lưu vào DonHang, ChiTietDonHang
                String maDonHangMoi = thanhToanDAO.taoDonHang(
                    defaultKhachId, tenNhan, sdt, diaChi, ghiChu, 
                    "BANKING", mon, 1, 
                    null, null, null, null, true
                );
                
                System.out.println("🚀 [AUTO-ORDER] Đã tự động tạo thành công đơn hàng: " + maDonHangMoi);
            }
        } catch (Exception ex) {
            System.err.println("⚠️ [WARNING] Không thể tự động tạo đơn hàng từ Webhook: " + ex.getMessage());
            ex.printStackTrace();
        }

        // 5. Phản hồi lại cho SePay báo thành công (HTTP 200)
        response.setContentType("application/json;charset=UTF-8");
        response.setStatus(HttpServletResponse.SC_OK);
        response.getWriter().write("{\"status\":\"success\"}");
    }

    private double extractJsonNumber(String json, String key) {
        try {
            int idx = json.indexOf("\"" + key + "\":");
            if (idx == -1) idx = json.indexOf("\"" + key + "\" :");
            if (idx == -1) return 0;
            int start = json.indexOf(":", idx) + 1;
            int end = start;
            while (end < json.length() && (Character.isDigit(json.charAt(end)) || json.charAt(end) == '.')) {
                end++;
            }
            return Double.parseDouble(json.substring(start, end).trim());
        } catch (Exception e) {
            return 0;
        }
    }

    private String extractJsonString(String json, String key) {
        try {
            int idx = json.indexOf("\"" + key + "\":");
            if (idx == -1) idx = json.indexOf("\"" + key + "\" :");
            if (idx == -1) return "";
            int start = json.indexOf("\"", json.indexOf(":", idx)) + 1;
            int end = json.indexOf("\"", start);
            return json.substring(start, end);
        } catch (Exception e) {
            return "";
        }
    }
}