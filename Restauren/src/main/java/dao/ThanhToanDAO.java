package dao;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Types;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.UUID;

import util.DBConnectf;
import model.DonHang;

public class ThanhToanDAO {

    /** Món hàng khách đang thanh toán: 1 sản phẩm trong DB hoặc 1 combo. */
    public static class Mon {
        public Integer spId;        // null nếu là combo
        public int comboId;         // 0 nếu là sản phẩm
        public String ten;
        public BigDecimal gia;
        public String hinh;
        public String emoji;
        public String donVi;
        public int tonKho = Integer.MAX_VALUE;

        public Integer getSpId() { return spId; }
        public int getComboId() { return comboId; }
        public String getTen() { return ten; }
        public BigDecimal getGia() { return gia; }
        public String getHinh() { return hinh; }
        public String getEmoji() { return emoji; }
        public String getDonVi() { return donVi; }
        public int getTonKho() { return tonKho; }
    }

    /** Lấy sản phẩm đang bán theo id (giá luôn lấy từ DB, không tin dữ liệu từ trình duyệt). */
    public Mon findSanPham(int id) {
        String sql = "SELECT id, ten, gia, hinh_anh, don_vi_tinh, so_luong "
                   + "FROM SanPham WHERE id = ? AND trang_thai = 1";
        try (Connection conn = DBConnectf.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Mon m = new Mon();
                    m.spId = rs.getInt("id");
                    m.ten = rs.getString("ten");
                    m.gia = rs.getBigDecimal("gia");
                    m.hinh = rs.getString("hinh_anh");
                    m.donVi = rs.getString("don_vi_tinh");
                    m.tonKho = rs.getInt("so_luong");
                    return m;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    /** Bản cũ (không có xuất hóa đơn, vị trí bản đồ), giữ lại để tương thích ngược. */
    public String taoDonHang(int khachId, String tenNhan, String sdt, String diaChi,
                             String ghiChu, String phuongThuc, Mon mon, int soLuong) throws SQLException {
        return taoDonHang(khachId, tenNhan, sdt, diaChi, ghiChu, phuongThuc, mon, soLuong, null, null, null, null, false);
    }

    /** Bản có vị trí bản đồ nhưng chưa có xuất hóa đơn. */
    public String taoDonHang(int khachId, String tenNhan, String sdt, String diaChi,
                             String ghiChu, String phuongThuc, Mon mon, int soLuong,
                             Double viDo, Double kinhDo, Double khoangCachKm, Integer thoiGianPhut) throws SQLException {
        return taoDonHang(khachId, tenNhan, sdt, diaChi, ghiChu, phuongThuc, mon, soLuong, viDo, kinhDo, khoangCachKm, thoiGianPhut, false);
    }

    /**
     * Lưu đơn hàng, tự động trừ kho sản phẩm và ghi nhận Phiếu Xuất kho (`inventory_transactions`) ngay khi đặt hàng thành công.
     * @return mã đơn, ví dụ DH20261114-0004
     */
    public String taoDonHang(int khachId, String tenNhan, String sdt, String diaChi,
                             String ghiChu, String phuongThuc, Mon mon, int soLuong,
                             Double viDo, Double kinhDo, Double khoangCachKm, Integer thoiGianPhut, boolean xuatHoaDon) throws SQLException {
        BigDecimal tong = mon.gia.multiply(BigDecimal.valueOf(soLuong));
        String tam = "TMP" + UUID.randomUUID().toString().replace("-", "").substring(0, 20);

        try (Connection conn = DBConnectf.getConnection()) {
            conn.setAutoCommit(false);
            try {
                int donId;
                // 1. Lưu thông tin đơn hàng vào bảng DonHang
                try (PreparedStatement ps = conn.prepareStatement(
                        "INSERT INTO DonHang (ma_don, khach_hang_id, ten_nguoi_nhan, sdt, dia_chi, ghi_chu, "
                      + "phuong_thuc_tt, tong_tien, trang_thai, vi_do, kinh_do, khoang_cach_km, thoi_gian_phut, xuat_hoa_don) "
                      + "VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?)",
                        Statement.RETURN_GENERATED_KEYS)) {
                    ps.setString(1, tam);
                    ps.setInt(2, khachId);
                    ps.setString(3, tenNhan);
                    ps.setString(4, sdt);
                    ps.setString(5, diaChi);
                    if (ghiChu == null || ghiChu.isEmpty()) ps.setNull(6, Types.NVARCHAR);
                    else ps.setString(6, ghiChu);
                    ps.setString(7, phuongThuc);
                    ps.setBigDecimal(8, tong);
                    ps.setString(9, DonHang.CHO_XU_LY);
                    if (viDo == null) ps.setNull(10, Types.FLOAT); else ps.setDouble(10, viDo);
                    if (kinhDo == null) ps.setNull(11, Types.FLOAT); else ps.setDouble(11, kinhDo);
                    if (khoangCachKm == null) ps.setNull(12, Types.DECIMAL); else ps.setBigDecimal(12, BigDecimal.valueOf(khoangCachKm));
                    if (thoiGianPhut == null) ps.setNull(13, Types.INTEGER); else ps.setInt(13, thoiGianPhut);
                    ps.setBoolean(14, xuatHoaDon);
                    ps.executeUpdate();
                    try (ResultSet k = ps.getGeneratedKeys()) {
                        k.next();
                        donId = k.getInt(1);
                    }
                }

                // Cập nhật mã đơn chính thức theo ngày tháng và ID
                String maDon = "DH" + LocalDate.now().format(DateTimeFormatter.BASIC_ISO_DATE)
                             + "-" + String.format("%04d", donId);
                try (PreparedStatement ps = conn.prepareStatement("UPDATE DonHang SET ma_don = ? WHERE id = ?")) {
                    ps.setString(1, maDon);
                    ps.setInt(2, donId);
                    ps.executeUpdate();
                }

                // 2. Lưu chi tiết đơn hàng vào bảng ChiTietDonHang
                try (PreparedStatement ps = conn.prepareStatement(
                        "INSERT INTO ChiTietDonHang (don_hang_id, san_pham_id, ten_san_pham, don_gia, so_luong) "
                      + "VALUES (?,?,?,?,?)")) {
                    ps.setInt(1, donId);
                    if (mon.spId == null) ps.setNull(2, Types.INTEGER);
                    else ps.setInt(2, mon.spId);
                    ps.setString(3, mon.ten);
                    ps.setBigDecimal(4, mon.gia);
                    ps.setInt(5, soLuong);
                    ps.executeUpdate();
                }

                // 3. TỰ ĐỘNG TRỪ KHO VÀ GHI NHẬN PHIẾU XUẤT KHO (inventory_transactions)
                if (mon.spId != null) {
                    // Trừ số lượng tồn kho trong bảng sản phẩm
                    try (PreparedStatement psStock = conn.prepareStatement(
                            "UPDATE SanPham SET so_luong = so_luong - ? WHERE id = ?")) {
                        psStock.setInt(1, soLuong);
                        psStock.setInt(2, mon.spId);
                        psStock.executeUpdate();
                    }

                    // Tự động sinh phiếu xuất kho liên kết trực tiếp với đơn hàng (order_id)
                    try (PreparedStatement psInv = conn.prepareStatement(
                            "INSERT INTO inventory_transactions (transaction_type, supplier_id, product_name, quantity, unit_price, total_amount, order_id) "
                          + "VALUES ('EXPORT', NULL, ?, ?, ?, ?, ?)")) {
                        psInv.setNString(1, mon.ten);
                        psInv.setInt(2, soLuong);
                        psInv.setBigDecimal(3, mon.gia);
                        psInv.setBigDecimal(4, tong);
                        psInv.setInt(5, donId);
                        psInv.executeUpdate();
                    }
                }

                conn.commit();
                return maDon;
            } catch (SQLException ex) {
                conn.rollback();
                throw ex;
            } finally {
                conn.setAutoCommit(true);
            }
        }
    }
}