package servlet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import dao.VideoTikTokDAO;

@WebServlet("/video-tiktok")
public class VideoTikTokServlet extends HttpServlet {

    private VideoTikTokDAO dao = new VideoTikTokDAO();

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute("listVideo", dao.getAll());

        request.getRequestDispatcher("/lives/video-tiktok.jsp")
                .forward(request, response);
    }
}