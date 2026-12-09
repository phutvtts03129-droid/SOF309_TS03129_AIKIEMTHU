package dao;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import util.DBConnectf;
import model.DonHang;

public class BaoCaoDoanhThuDAO {

    public static class BaoCaoData {
        public BigDecimal tongDoanhThu = BigDecimal.ZERO;
        public int tongDonHopLe = 0;
        public int tongDonHuy = 0;
        public BigDecimal giaTriDonTrungBinh = BigDecimal.ZERO;

        // 1. Doanh thu theo tháng (Tháng 1 -> Tháng 12 trong năm hiện tại) -> Bar chart
        public List<String> thangLabels = new ArrayList<>();
        public List<Double> doanhThuThang = new ArrayList<>();

        // 2. Doanh thu 7 ngày gần nhất -> Line chart
        public List<String> ngayLabels = new ArrayList<>();
        public List<Double> doanhThuNgay = new ArrayList<>();

        // 3. Tỷ trọng trạng thái đơn hàng -> Doughnut chart
        public Map<String, Integer> trangThaiMap = new LinkedHashMap<>();

        // 4. Top sản phẩm theo doanh thu -> Horizontal Bar chart
        public List<String> topSpLabels = new ArrayList<>();
        public List<Double> topSpDoanhThu = new ArrayList<>();
        public List<Integer> topSpSoLuong = new ArrayList<>();

        public BigDecimal getTongDoanhThu() { return tongDoanhThu; }
        public int getTongDonHopLe() { return tongDonHopLe; }
        public int getTongDonHuy() { return tongDonHuy; }
        public BigDecimal getGiaTriDonTrungBinh() { return giaTriDonTrungBinh; }
        public List<String> getThangLabels() { return thangLabels; }
        public List<Double> getDoanhThuThang() { return doanhThuThang; }
        public List<String> getNgayLabels() { return ngayLabels; }
        public List<Double> getDoanhThuNgay() { return doanhThuNgay; }
        public Map<String, Integer> getTrangThaiMap() { return trangThaiMap; }
        public List<String> getTopSpLabels() { return topSpLabels; }
        public List<Double> getTopSpDoanhThu() { return topSpDoanhThu; }
        public List<Integer> getTopSpSoLuong() { return topSpSoLuong; }
    }

    public BaoCaoData layBaoCao() {
        BaoCaoData data = new BaoCaoData();

        // Khởi tạo đủ 12 tháng & 7 ngày để biểu đồ không bị thiếu cột khi chưa có đơn
        double[] arrThang = new double[12];
        for (int i = 0; i < 12; i++) {
            data.thangLabels.add("T" + (i + 1));
        }

        // 1. Tổng doanh thu & đơn hợp lệ (trừ đơn hủy)
        String sqlTong =
                "SELECT COALESCE(SUM(tong_tien), 0) AS tong_dt, "
              + "       COUNT(*) AS so_don, "
              + "       COALESCE(AVG(tong_tien), 0) AS avg_don "
              + "FROM DonHang "
              + "WHERE (trang_thai IS NULL OR trang_thai <> ?) "
              + "  AND COALESCE(trang_thai, N'') NOT LIKE N'%Hủy%'";

        try (Connection conn = DBConnectf.getConnection();
             PreparedStatement ps = conn.prepareStatement(sqlTong)) {
            ps.setString(1, DonHang.DA_HUY);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    BigDecimal tong = rs.getBigDecimal("tong_dt");
                    BigDecimal avg = rs.getBigDecimal("avg_don");
                    data.tongDoanhThu = tong != null ? tong : BigDecimal.ZERO;
                    data.tongDonHopLe = rs.getInt("so_don");
                    data.giaTriDonTrungBinh = avg != null ? avg.setScale(0, RoundingMode.HALF_UP) : BigDecimal.ZERO;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        // 2. Thống kê số lượng đơn theo trạng thái
        String sqlTrangThai =
                "SELECT COALESCE(trang_thai, N'Chưa rõ') AS tt, COUNT(*) AS sl "
              + "FROM DonHang GROUP BY trang_thai";
        try (Connection conn = DBConnectf.getConnection();
             PreparedStatement ps = conn.prepareStatement(sqlTrangThai);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                String tt = rs.getString("tt");
                int sl = rs.getInt("sl");
                data.trangThaiMap.put(tt, sl);
                if (DonHang.DA_HUY.equals(tt) || tt.toLowerCase().contains("hủy") || tt.toLowerCase().contains("huy")) {
                    data.tongDonHuy += sl;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        // 3. Doanh thu theo từng tháng trong năm hiện tại
        String sqlThang =
                "SELECT MONTH(ngay_dat) AS thang, COALESCE(SUM(tong_tien), 0) AS dt "
              + "FROM DonHang "
              + "WHERE YEAR(ngay_dat) = YEAR(GETDATE()) "
              + "  AND (trang_thai IS NULL OR trang_thai <> ?) "
              + "  AND COALESCE(trang_thai, N'') NOT LIKE N'%Hủy%' "
              + "GROUP BY MONTH(ngay_dat)";
        try (Connection conn = DBConnectf.getConnection();
             PreparedStatement ps = conn.prepareStatement(sqlThang)) {
            ps.setString(1, DonHang.DA_HUY);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    int m = rs.getInt("thang");
                    if (m >= 1 && m <= 12) {
                        arrThang[m - 1] = rs.getDouble("dt");
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        for (double v : arrThang) {
            data.doanhThuThang.add(v);
        }

        // 4. Doanh thu 7 ngày gần nhất
        Map<String, Double> mapNgay = new LinkedHashMap<>();
        String sqlNgay =
                "SELECT CONVERT(VARCHAR(10), ngay_dat, 23) AS ngay_str, COALESCE(SUM(tong_tien), 0) AS dt "
              + "FROM DonHang "
              + "WHERE ngay_dat >= DATEADD(day, -6, CAST(GETDATE() AS DATE)) "
              + "  AND (trang_thai IS NULL OR trang_thai <> ?) "
              + "  AND COALESCE(trang_thai, N'') NOT LIKE N'%Hủy%' "
              + "GROUP BY CONVERT(VARCHAR(10), ngay_dat, 23) "
              + "ORDER BY ngay_str ASC";
        try (Connection conn = DBConnectf.getConnection();
             PreparedStatement ps = conn.prepareStatement(sqlNgay)) {
            ps.setString(1, DonHang.DA_HUY);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    mapNgay.put(rs.getString("ngay_str"), rs.getDouble("dt"));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        for (Map.Entry<String, Double> entry : mapNgay.entrySet()) {
            data.ngayLabels.add(entry.getKey());
            data.doanhThuNgay.add(entry.getValue());
        }

        // 5. Top 5 nông sản có doanh thu cao nhất từ ChiTietDonHang
        String sqlTopSp =
                "SELECT TOP 5 COALESCE(ct.ten_san_pham, N'Sản phẩm') AS ten_sp, "
              + "       COALESCE(SUM(ct.so_luong), 0) AS tong_sl, "
              + "       COALESCE(SUM(ct.so_luong * ct.don_gia), 0) AS tong_tien_sp "
              + "FROM ChiTietDonHang ct "
              + "JOIN DonHang dh ON ct.don_hang_id = dh.id "
              + "WHERE (dh.trang_thai IS NULL OR dh.trang_thai <> ?) "
              + "  AND COALESCE(dh.trang_thai, N'') NOT LIKE N'%Hủy%' "
              + "GROUP BY COALESCE(ct.ten_san_pham, N'Sản phẩm') "
              + "ORDER BY tong_tien_sp DESC";
        try (Connection conn = DBConnectf.getConnection();
             PreparedStatement ps = conn.prepareStatement(sqlTopSp)) {
            ps.setString(1, DonHang.DA_HUY);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    data.topSpLabels.add(rs.getString("ten_sp"));
                    data.topSpSoLuong.add(rs.getInt("tong_sl"));
                    data.topSpDoanhThu.add(rs.getDouble("tong_tien_sp"));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return data;
    }
}