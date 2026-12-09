package util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnectf {
    public static Connection getConnection() {
        // Dùng chuẩn cổng 1433, bỏ hoàn toàn tên instance để tránh lỗi phân giải UDP
    	String connectionURL = "jdbc:sqlserver://localhost:1433;databaseName=nha;encrypt=true;trustServerCertificate=true;";
        try {
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
            return DriverManager.getConnection(connectionURL, "sa", "123456");
        } catch (ClassNotFoundException e) {
            System.err.println("LỖI: Thiếu thư viện JDBC Driver!");
        } catch (SQLException e) {
            System.err.println("LỖI: Không thể kết nối SQL Server!");
            e.printStackTrace();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public static void main(String[] args) {
        System.out.println("--- Đang kiểm tra kết nối... ---");
        Connection conn = getConnection();
        if (conn != null) {
            System.out.println("THÀNH CÔNG: Đã kết nối tới SQL Server!");
        } else {
            System.out.println("THẤT BẠI: Kết nối trả về NULL.");
        }
    }
}