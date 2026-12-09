package dao;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import util.DBConnectf;
import model.DonHang;

public class DashboardDAO {

    public static class SanPhamBanChay {
        public int id;
        public String ten;
        public BigDecimal gia;
        public String hinhAnh;
        public String donViTinh;
        public int tonKho;
        public int daBan;

        public int getId() { return id; }
        public String getTen() { return ten; }
        public BigDecimal getGia() { return gia; }
        public String getHinhAnh() { return hinhAnh; }
        public String getDonViTinh() { return donViTinh; }
        public int getTonKho() { return tonKho; }
        public int getDaBan() { return daBan; }
    }

    public static class DashboardStats {
        public BigDecimal tongDoanhThuThang = BigDecimal.ZERO;
        public int donHoanThanhThang = 0;
        public BigDecimal giaTriDonTrungBinh = BigDecimal.ZERO;
        public List<SanPhamBanChay> banChay = new ArrayList<>();

        public BigDecimal getTongDoanhThuThang() { return tongDoanhThuThang; }
        public int getDonHoanThanhThang() { return donHoanThanhThang; }
        public BigDecimal getGiaTriDonTrungBinh() { return giaTriDonTrungBinh; }
        public List<SanPhamBanChay> getBanChay() { return banChay; }
    }

    public DashboardStats layThongKe() {
        DashboardStats stats = new DashboardStats();

        // 1. Tổng doanh thu, số đơn và giá trị đơn trung bình trong tháng (trừ đơn đã hủy)
        String sqlDoanhThu =
                "SELECT COALESCE(SUM(tong_tien), 0) AS tong_dt, "
              + "       COUNT(*) AS so_don, "
              + "       COALESCE(AVG(tong_tien), 0) AS don_tb "
              + "FROM DonHang "
              + "WHERE YEAR(ngay_dat) = YEAR(GETDATE()) AND MONTH(ngay_dat) = MONTH(GETDATE()) "
              + "  AND (trang_thai IS NULL OR trang_thai <> ?) "
              + "  AND COALESCE(trang_thai, N'') NOT LIKE N'%Hủy%'";

        try (Connection conn = DBConnectf.getConnection();
             PreparedStatement ps = conn.prepareStatement(sqlDoanhThu)) {
            ps.setString(1, DonHang.DA_HUY);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    BigDecimal tongDt = rs.getBigDecimal("tong_dt");
                    BigDecimal avgDon = rs.getBigDecimal("don_tb");
                    stats.tongDoanhThuThang = tongDt != null ? tongDt : BigDecimal.ZERO;
                    stats.donHoanThanhThang = rs.getInt("so_don");
                    stats.giaTriDonTrungBinh = avgDon != null
                            ? avgDon.setScale(0, RoundingMode.HALF_UP)
                            : BigDecimal.ZERO;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        // 2. Top 3 nông sản bán chạy theo tổng số lượng khách đặt trong ChiTietDonHang
        String sqlBanChay =
                "SELECT TOP 3 sp.id, sp.ten, sp.gia, sp.hinh_anh, sp.don_vi_tinh, sp.so_luong, "
              + "       COALESCE(SUM(ct.so_luong), 0) AS da_ban "
              + "FROM ChiTietDonHang ct "
              + "JOIN DonHang dh ON ct.don_hang_id = dh.id "
              + "JOIN SanPham sp ON ct.san_pham_id = sp.id "
              + "WHERE (dh.trang_thai IS NULL OR dh.trang_thai <> ?) "
              + "  AND COALESCE(dh.trang_thai, N'') NOT LIKE N'%Hủy%' "
              + "GROUP BY sp.id, sp.ten, sp.gia, sp.hinh_anh, sp.don_vi_tinh, sp.so_luong "
              + "ORDER BY da_ban DESC, sp.id DESC";

        try (Connection conn = DBConnectf.getConnection();
             PreparedStatement ps = conn.prepareStatement(sqlBanChay)) {
            ps.setString(1, DonHang.DA_HUY);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    SanPhamBanChay item = new SanPhamBanChay();
                    item.id = rs.getInt("id");
                    item.ten = rs.getString("ten");
                    item.gia = rs.getBigDecimal("gia") != null ? rs.getBigDecimal("gia") : BigDecimal.ZERO;
                    item.hinhAnh = rs.getString("hinh_anh");
                    item.donViTinh = rs.getString("don_vi_tinh");
                    item.tonKho = rs.getInt("so_luong");
                    item.daBan = rs.getInt("da_ban");
                    stats.banChay.add(item);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return stats;
    }
}