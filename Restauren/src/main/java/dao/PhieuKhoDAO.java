package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;
import util.DBConnectf;

public class PhieuKhoDAO {

    public static class PhieuKhoItem {
        public int maPhieu;
        public String loaiPhieu;
        public String nhaVuon;
        public Timestamp ngayTao;
        public String nguoiThucHien;
        public String ghiChu;
        public int maSanPham;
        public int soLuong;
        public double donGia;

        public int getMaPhieu() { return maPhieu; }
        public String getLoaiPhieu() { return loaiPhieu; }
        public String getNhaVuon() { return nhaVuon; }
        public Timestamp getNgayTao() { return ngayTao; }
        public String getNguoiThucHien() { return nguoiThucHien; }
        public String getGhiChu() { return ghiChu; }
        public int getMaSanPham() { return maSanPham; }
        public int getSoLuong() { return soLuong; }
        public double getDonGia() { return donGia; }
    }

    private Connection getConnection() throws Exception {
        return DBConnectf.getConnection();
    }

    private String timNhaVuonGanNhat(Connection conn, int maSanPham) throws Exception {
        String sql = "SELECT TOP 1 pk.NhaVuon "
                   + "FROM PhieuKho pk "
                   + "JOIN ChiTietPhieuKho ct ON pk.MaPhieu = ct.MaPhieu "
                   + "WHERE ct.MaSanPham = ? AND pk.LoaiPhieu = 'NHAP' "
                   + "AND pk.NhaVuon IS NOT NULL AND LTRIM(RTRIM(pk.NhaVuon)) <> '' "
                   + "ORDER BY pk.NgayTao DESC, pk.MaPhieu DESC";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, maSanPham);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getString("NhaVuon");
                }
            }
        }
        return null;
    }

    public void taoPhieuKho(String loaiPhieu, String nhaVuon, String nguoiThucHien, String ghiChu,
            int maSanPham, int soLuong, double donGia) throws Exception {

        if (!"NHAP".equals(loaiPhieu) && !"XUAT".equals(loaiPhieu)) {
            throw new IllegalArgumentException("Loai phieu khong hop le.");
        }
        if (soLuong <= 0) {
            throw new IllegalArgumentException("So luong phai lon hon 0.");
        }

        Connection conn = null;
        try {
            conn = getConnection();
            conn.setAutoCommit(false);

            String nhaVuonSuDung = (nhaVuon != null) ? nhaVuon.trim() : "";
            if ("NHAP".equals(loaiPhieu) && nhaVuonSuDung.isEmpty()) {
                String tuDong = timNhaVuonGanNhat(conn, maSanPham);
                if (tuDong != null) {
                    nhaVuonSuDung = tuDong;
                }
            }

            if ("XUAT".equals(loaiPhieu)) {
                String sqlCheck = "SELECT so_luong FROM SanPham WHERE id = ?";
                try (PreparedStatement psCheck = conn.prepareStatement(sqlCheck)) {
                    psCheck.setInt(1, maSanPham);
                    try (ResultSet rs = psCheck.executeQuery()) {
                        if (!rs.next()) {
                            throw new IllegalStateException("Khong tim thay san pham.");
                        }
                        int tonHienTai = rs.getInt("so_luong");
                        if (tonHienTai < soLuong) {
                            throw new IllegalStateException(
                                    "Khong du ton kho (hien con: " + tonHienTai + ").");
                        }
                    }
                }
            }

            int maPhieuMoi = 0;
            String sqlPhieu = "INSERT INTO PhieuKho (LoaiPhieu, NhaVuon, NguoiThucHien, GhiChu) VALUES (?, ?, ?, ?)";
            try (PreparedStatement psPhieu = conn.prepareStatement(
                    sqlPhieu, Statement.RETURN_GENERATED_KEYS)) {
                psPhieu.setString(1, loaiPhieu);
                psPhieu.setString(2, nhaVuonSuDung.isEmpty() ? null : nhaVuonSuDung);
                psPhieu.setString(3, nguoiThucHien);
                psPhieu.setString(4, ghiChu);
                psPhieu.executeUpdate();

                try (ResultSet rsKey = psPhieu.getGeneratedKeys()) {
                    if (rsKey.next()) {
                        maPhieuMoi = rsKey.getInt(1);
                    }
                }
            }

            String sqlChiTiet = "INSERT INTO ChiTietPhieuKho (MaPhieu, MaSanPham, SoLuong, DonGia) VALUES (?, ?, ?, ?)";
            try (PreparedStatement psCt = conn.prepareStatement(sqlChiTiet)) {
                psCt.setInt(1, maPhieuMoi);
                psCt.setInt(2, maSanPham);
                psCt.setInt(3, soLuong);
                psCt.setDouble(4, donGia);
                psCt.executeUpdate();
            }

            String sqlUpdateTon = "NHAP".equals(loaiPhieu)
                    ? "UPDATE SanPham SET so_luong = so_luong + ? WHERE id = ?"
                    : "UPDATE SanPham SET so_luong = so_luong - ? WHERE id = ? AND so_luong >= ?";

            try (PreparedStatement psUpd = conn.prepareStatement(sqlUpdateTon)) {
                psUpd.setInt(1, soLuong);
                psUpd.setInt(2, maSanPham);
                if ("XUAT".equals(loaiPhieu)) {
                    psUpd.setInt(3, soLuong);
                }
                int rows = psUpd.executeUpdate();
                if (rows == 0) {
                    throw new IllegalStateException("Cap nhat ton kho that bai.");
                }
            }

            conn.commit();
        } catch (Exception e) {
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (Exception ignored) {
                }
            }
            throw e;
        } finally {
            if (conn != null) {
                try {
                    conn.setAutoCommit(true);
                    conn.close();
                } catch (Exception ignored) {
                }
            }
        }
    }

    public void ghiPhieuXuatDonHang(String maDon, int maSanPham, int soLuong, double donGia) throws Exception {
        if (soLuong <= 0) {
            return;
        }
        String sqlPhieu = "INSERT INTO PhieuKho (LoaiPhieu, NhaVuon, NguoiThucHien, GhiChu) VALUES ('XUAT', NULL, ?, ?)";
        String sqlChiTiet = "INSERT INTO ChiTietPhieuKho (MaPhieu, MaSanPham, SoLuong, DonGia) VALUES (?, ?, ?, ?)";

        Connection conn = null;
        try {
            conn = getConnection();
            conn.setAutoCommit(false);

            int maPhieuMoi = 0;
            try (PreparedStatement psPhieu = conn.prepareStatement(sqlPhieu, Statement.RETURN_GENERATED_KEYS)) {
                psPhieu.setString(1, "Hệ thống đơn hàng");
                psPhieu.setString(2, "Xuất tự động cho đơn " + maDon);
                psPhieu.executeUpdate();

                try (ResultSet rsKey = psPhieu.getGeneratedKeys()) {
                    if (rsKey.next()) {
                        maPhieuMoi = rsKey.getInt(1);
                    }
                }
            }

            try (PreparedStatement psCt = conn.prepareStatement(sqlChiTiet)) {
                psCt.setInt(1, maPhieuMoi);
                psCt.setInt(2, maSanPham);
                psCt.setInt(3, soLuong);
                psCt.setDouble(4, donGia);
                psCt.executeUpdate();
            }

            conn.commit();
        } catch (Exception e) {
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (Exception ignored) {
                }
            }
            throw e;
        } finally {
            if (conn != null) {
                try {
                    conn.setAutoCommit(true);
                    conn.close();
                } catch (Exception ignored) {
                }
            }
        }
    }

    public List<PhieuKhoItem> layDanhSachPhieu(String loaiLoc) throws Exception {
        List<PhieuKhoItem> list = new ArrayList<>();
        boolean locTheoLoai = "NHAP".equals(loaiLoc) || "XUAT".equals(loaiLoc);

        StringBuilder sql = new StringBuilder(
                "SELECT TOP 50 pk.MaPhieu, pk.LoaiPhieu, pk.NhaVuon, pk.NgayTao, pk.NguoiThucHien, pk.GhiChu, "
              + "ct.MaSanPham, ct.SoLuong, ct.DonGia "
              + "FROM PhieuKho pk "
              + "JOIN ChiTietPhieuKho ct ON pk.MaPhieu = ct.MaPhieu ");

        if (locTheoLoai) {
            sql.append("WHERE pk.LoaiPhieu = ? ");
        }
        sql.append("ORDER BY pk.NgayTao DESC, pk.MaPhieu DESC");

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            if (locTheoLoai) {
                ps.setString(1, loaiLoc);
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    PhieuKhoItem item = new PhieuKhoItem();
                    item.maPhieu = rs.getInt("MaPhieu");
                    item.loaiPhieu = rs.getString("LoaiPhieu");
                    item.nhaVuon = rs.getString("NhaVuon");
                    item.ngayTao = rs.getTimestamp("NgayTao");
                    item.nguoiThucHien = rs.getString("NguoiThucHien");
                    item.ghiChu = rs.getString("GhiChu");
                    item.maSanPham = rs.getInt("MaSanPham");
                    item.soLuong = rs.getInt("SoLuong");
                    item.donGia = rs.getDouble("DonGia");
                    list.add(item);
                }
            }
        }
        return list;
    }
}