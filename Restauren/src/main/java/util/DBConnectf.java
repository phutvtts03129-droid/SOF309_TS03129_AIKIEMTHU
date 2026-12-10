package util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnectf {

    private static String env(String key, String def) {
        String v = System.getenv(key);
        return (v == null || v.isEmpty()) ? def : v;
    }

    public static Connection getConnection() {
        String host = env("DB_HOST", "localhost");
        String port = env("DB_PORT", "1433");
        String user = env("DB_USER", "sa");
        String pass = env("DB_PASSWORD", "123456");   // mặc định cho máy local

        String connectionURL = "jdbc:sqlserver://" + host + ":" + port
                + ";databaseName=nha;encrypt=true;trustServerCertificate=true;";
        try {
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
            return DriverManager.getConnection(connectionURL, user, pass);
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
}
