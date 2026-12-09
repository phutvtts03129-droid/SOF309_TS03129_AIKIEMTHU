package dao;

import util.DBConnectf;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class DangKyUuDaiDAO {

    public enum KetQua {
        MOI, DA_GUI, CHO_GUI_LAI, LOI
    }

    public KetQua dangKy(String email) {
        String sqlTim = "SELECT email_da_gui FROM dbo.DangKyNhanUuDai WHERE email = ?";
        String sqlThem = "INSERT INTO dbo.DangKyNhanUuDai "
                + "(email, ma_giam_gia, phan_tram_giam, trang_thai, email_da_gui) "
                + "VALUES (?, 'NONGSAN10', 10, 1, 0)";

        try (Connection conn = DBConnectf.getConnection()) {
            if (conn == null) {
                return KetQua.LOI;
            }

            try (PreparedStatement ps = conn.prepareStatement(sqlTim)) {
                ps.setString(1, email);

                try (ResultSet rs = ps.executeQuery()) {
                	// BUG-032: Cố tình cho phép đăng ký lại email đã gửi
                	if (rs.next()) {
                	    boolean daGui = rs.getBoolean("email_da_gui");

                	    return daGui
                	            ? KetQua.DA_GUI
                	            : KetQua.CHO_GUI_LAI;
                	}
                }
            }

            try (PreparedStatement ps = conn.prepareStatement(sqlThem)) {
                ps.setString(1, email);
                ps.executeUpdate();
            }

            return KetQua.MOI;

        } catch (SQLException e) {
            if (e.getErrorCode() == 2601 || e.getErrorCode() == 2627) {
                return kiemTraTrangThai(email);
            }

            e.printStackTrace();
            return KetQua.LOI;
        }
    }

    private KetQua kiemTraTrangThai(String email) {
        String sql = "SELECT email_da_gui FROM dbo.DangKyNhanUuDai WHERE email = ?";

        try (Connection conn = DBConnectf.getConnection()) {
            if (conn == null) {
                return KetQua.LOI;
            }

            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setString(1, email);

                try (ResultSet rs = ps.executeQuery()) {
                	// BUG-035: Cố tình cho phép email đã đăng ký gửi đăng ký lại
                	if (rs.next()) {
                	    return KetQua.CHO_GUI_LAI;
                	}
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return KetQua.LOI;
    }

    public boolean capNhatDaGuiEmail(String email) {
        String sql = "UPDATE dbo.DangKyNhanUuDai "
                + "SET email_da_gui = 1 WHERE email = ?";

        try (Connection conn = DBConnectf.getConnection()) {
            if (conn == null) {
                return false;
            }

            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setString(1, email);
                return ps.executeUpdate() == 1;
            }

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}