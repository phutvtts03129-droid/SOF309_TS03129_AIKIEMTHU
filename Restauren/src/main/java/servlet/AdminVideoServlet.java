package servlet;

import java.io.IOException;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

import dao.VideoTikTokDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.VideoTikTok;

@WebServlet("/admin-video")
public class AdminVideoServlet extends HttpServlet {

    private VideoTikTokDAO dao = new VideoTikTokDAO();

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute("listVideo", dao.getAllAdmin());

        request.getRequestDispatcher("/lives/admin-video.jsp")
                .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        if ("them".equals(action)) {

            String tieuDe = request.getParameter("tieuDe");
            String linkVideo = request.getParameter("linkVideo");

            if (tieuDe != null && linkVideo != null
                    && !tieuDe.trim().isEmpty()) {

                linkVideo = linkVideo.trim();

                // Lấy mã video từ đường dẫn TikTok
                Pattern pattern = Pattern.compile(
                        "tiktok\\.com/@[^/]+/video/(\\d+)");

                Matcher matcher = pattern.matcher(linkVideo);

                if (matcher.find()) {

                    String idVideo = matcher.group(1);

                    VideoTikTok video = new VideoTikTok();

                    video.setTieuDe(tieuDe.trim());
                    video.setLinkVideo(linkVideo);
                    video.setIdVideo(idVideo);
                    video.setTrangThai(true);

                    dao.them(video);
                }
            }
        }

        if ("xoa".equals(action)) {

            try {

                int id = Integer.parseInt(
                        request.getParameter("id"));

                dao.xoa(id);

            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }

        response.sendRedirect(
                request.getContextPath() + "/admin-video");
    }
}