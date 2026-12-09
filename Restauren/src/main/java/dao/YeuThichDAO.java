package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import util.DBConnectf;
import model.User;
import model.SanPham;

public class YeuThichDAO {

    /**
     * Lấy MaKhachHang tương ứng với sessionUser (thường là login.User dưới attribute "currentUser").
     */
    public Integer resolveMaKhachHang(Object sessionUser) {
        if (sessionUser == null) {
            return null;
        }

        if (sessionUser instanceof User) {
            User u = (User) sessionUser;

            // 1. Tìm theo MaTK = u.getId()
            Integer maKH = findMaKHByMaTK(u.getId());
            if (maKH != null) {
                return maKH;
            }

            // 2. Tìm theo Email (nếu có) và cập nhật lại MaTK nếu đang trống
            if (u.getEmail() != null && !u.getEmail().trim().isEmpty()) {
                maKH = findMaKHByEmail(u.getEmail().trim());
                if (maKH != null) {
                    linkMaTK(maKH, u.getId());
                    return maKH;
                }
            }

            // 3. Nếu MaKhachHang trùng luôn u.getId()
            if (existsCustomerByMaKH(u.getId())) {
                return u.getId();
            }

            // 4. Tạo mới dòng Customer khớp với tài khoản đang đăng nhập
            String hoTen = (u.getFullname() != null && !u.getFullname().trim().isEmpty())
                    ? u.getFullname().trim()
                    : ((u.getUsername() != null && !u.getUsername().trim().isEmpty())
                        ? u.getUsername().trim()
                        : ("Khach hang #" + u.getId()));
            String email = (u.getEmail() != null && !u.getEmail().trim().isEmpty()) ? u.getEmail().trim() : null;

            return insertCustomer(hoTen, email, u.getId());
        }

        if (sessionUser instanceof Number) {
            int num = ((Number) sessionUser).intValue();
            if (existsCustomerByMaKH(num)) return num;
            return findMaKHByMaTK(num);
        }

        return null;
    }

    private boolean existsCustomerByMaKH(int maKhachHang) {
        String sql = "SELECT 1 FROM Customer WHERE MaKhachHang = ?";
        try (Connection conn = DBConnectf.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, maKhachHang);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    private Integer findMaKHByMaTK(int maTK) {
        String sql = "SELECT MaKhachHang FROM Customer WHERE MaTK = ?";
        try (Connection conn = DBConnectf.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, maTK);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("MaKhachHang");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    private Integer findMaKHByEmail(String email) {
        String sql = "SELECT MaKhachHang FROM Customer WHERE Email = ?";
        try (Connection conn = DBConnectf.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("MaKhachHang");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    private void linkMaTK(int maKhachHang, int maTK) {
        String sql = "UPDATE Customer SET MaTK = ? WHERE MaKhachHang = ? AND (MaTK IS NULL OR MaTK = 0)";
        try (Connection conn = DBConnectf.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, maTK);
            ps.setInt(2, maKhachHang);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private Integer insertCustomer(String hoTen, String email, int maTK) {
        // Trường hợp 1: MaKhachHang tự tăng (IDENTITY)
        String sqlIdentity = "INSERT INTO Customer (HoTen, Email, MaTK, TrangThai) VALUES (?, ?, ?, 1)";
        try (Connection conn = DBConnectf.getConnection();
             PreparedStatement ps = conn.prepareStatement(sqlIdentity)) {
            ps.setString(1, hoTen);
            ps.setString(2, email);
            ps.setInt(3, maTK);
            if (ps.executeUpdate() > 0) {
                return findMaKHByMaTK(maTK);
            }
        } catch (Exception ignored) {}

        // Trường hợp 2: MaKhachHang không tự tăng -> tự sinh MAX(MaKhachHang) + 1
        String sqlManualId = "INSERT INTO Customer (MaKhachHang, HoTen, Email, MaTK, TrangThai) " +
                             "SELECT ISNULL(MAX(MaKhachHang), 0) + 1, ?, ?, ?, 1 FROM Customer";
        try (Connection conn = DBConnectf.getConnection();
             PreparedStatement ps2 = conn.prepareStatement(sqlManualId)) {
            ps2.setString(1, hoTen);
            ps2.setString(2, email);
            ps2.setInt(3, maTK);
            if (ps2.executeUpdate() > 0) {
                return findMaKHByMaTK(maTK);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Integer> getFavoriteIds(int maKhachHang) {
        List<Integer> list = new ArrayList<>();
        String sql = "SELECT MaSP FROM YeuThichKhachHang WHERE MaKhachHang = ? ORDER BY NgayThem DESC";
        try (Connection conn = DBConnectf.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, maKhachHang);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(rs.getInt("MaSP"));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<SanPham> getFavoriteProducts(int maKhachHang) {
        List<SanPham> list = new ArrayList<>();
        String sql = "SELECT sp.* FROM SanPham sp " +
                     "INNER JOIN YeuThichKhachHang yt ON sp.id = yt.MaSP " +
                     "WHERE yt.MaKhachHang = ? ORDER BY yt.NgayThem DESC";
        try (Connection conn = DBConnectf.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, maKhachHang);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    SanPham sp = new SanPham();
                    sp.setId(rs.getInt("id"));
                    sp.setTen(rs.getString("ten"));
                    sp.setGia(rs.getDouble("gia"));
                    sp.setGiaGoc(rs.getDouble("gia_goc"));
                    sp.setSoLuong(rs.getInt("so_luong"));
                    sp.setDonViTinh(rs.getString("don_vi_tinh"));
                    sp.setHinhAnh(rs.getString("hinh_anh"));
                    sp.setMotaNgan(rs.getString("mota_ngan"));
                    sp.setXuatXu(rs.getString("xuat_xu"));
                    sp.setDanhMucId(rs.getInt("danh_muc_id"));
                    list.add(sp);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean toggleFavorite(int maKhachHang, int maSP) {
        String checkSql = "SELECT 1 FROM YeuThichKhachHang WHERE MaKhachHang = ? AND MaSP = ?";
        try (Connection conn = DBConnectf.getConnection();
             PreparedStatement checkPs = conn.prepareStatement(checkSql)) {
            checkPs.setInt(1, maKhachHang);
            checkPs.setInt(2, maSP);
            try (ResultSet rs = checkPs.executeQuery()) {
                if (rs.next()) {
                    removeFavorite(maKhachHang, maSP);
                    return false;
                }
            }
            String insertSql = "INSERT INTO YeuThichKhachHang (MaKhachHang, MaSP) VALUES (?, ?)";
            try (PreparedStatement insPs = conn.prepareStatement(insertSql)) {
                insPs.setInt(1, maKhachHang);
                insPs.setInt(2, maSP);
                insPs.executeUpdate();
                return true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean removeFavorite(int maKhachHang, int maSP) {
        String sql = "DELETE FROM YeuThichKhachHang WHERE MaKhachHang = ? AND MaSP = ?";
        try (Connection conn = DBConnectf.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, maKhachHang);
            ps.setInt(2, maSP);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}