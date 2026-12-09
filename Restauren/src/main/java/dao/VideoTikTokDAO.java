package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import util.DBConnectf;
import model.VideoTikTok;

public class VideoTikTokDAO {

    // Lấy tất cả video đang hoạt động
    public ArrayList<VideoTikTok> getAll() {

        ArrayList<VideoTikTok> danhSach = new ArrayList<>();

        String sql = "SELECT * FROM VideoTikTok WHERE trangThai = 1 ORDER BY id DESC";

        try (
            Connection conn = DBConnectf.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery()
        ) {

            while (rs.next()) {

                VideoTikTok video = new VideoTikTok();

                video.setId(rs.getInt("id"));
                video.setTieuDe(rs.getString("tieuDe"));
                video.setLinkVideo(rs.getString("linkVideo"));
                video.setIdVideo(rs.getString("idVideo"));
                video.setTrangThai(rs.getBoolean("trangThai"));

                danhSach.add(video);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return danhSach;
    }

    // Lấy tất cả video để quản lý
    public ArrayList<VideoTikTok> getAllAdmin() {

        ArrayList<VideoTikTok> danhSach = new ArrayList<>();

        String sql = "SELECT * FROM VideoTikTok ORDER BY id DESC";

        try (
            Connection conn = DBConnectf.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery()
        ) {

            while (rs.next()) {

                VideoTikTok video = new VideoTikTok();

                video.setId(rs.getInt("id"));
                video.setTieuDe(rs.getString("tieuDe"));
                video.setLinkVideo(rs.getString("linkVideo"));
                video.setIdVideo(rs.getString("idVideo"));
                video.setTrangThai(rs.getBoolean("trangThai"));

                danhSach.add(video);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return danhSach;
    }

    // Thêm video
    public boolean them(VideoTikTok video) {

        String sql = "INSERT INTO VideoTikTok "
                + "(tieuDe, linkVideo, idVideo, trangThai) "
                + "VALUES (?, ?, ?, 1)";

        try (
            Connection conn = DBConnectf.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql)
        ) {

            ps.setString(1, video.getTieuDe());
            ps.setString(2, video.getLinkVideo());
            ps.setString(3, video.getIdVideo());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // Xóa video
    public boolean xoa(int id) {

        String sql = "DELETE FROM VideoTikTok WHERE id = ?";

        try (
            Connection conn = DBConnectf.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql)
        ) {

            ps.setInt(1, id);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
}