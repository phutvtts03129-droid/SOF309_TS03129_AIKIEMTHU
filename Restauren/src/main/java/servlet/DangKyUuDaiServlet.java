package servlet;

import java.io.IOException;
import java.util.regex.Pattern;

import dao.DangKyUuDaiDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import util.EmailUuDaiUtil;

@WebServlet(
    name = "DangKyUuDaiServlet",
    urlPatterns = {"/dang-ky-uu-dai"}
)
public class DangKyUuDaiServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private static final Pattern EMAIL_PATTERN = Pattern.compile(
        "^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$"
    );

    private final DangKyUuDaiDAO dao = new DangKyUuDaiDAO();

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");


String email = request.getParameter("email");

if (email == null) {
    chuyenTrang(request, response, "invalid");
    return;
}

email = email.trim().toLowerCase();

// BUG-031: Cố tình bỏ qua kiểm tra định dạng email.
// Chỉ kiểm tra độ dài, không kiểm tra email có đúng định dạng hay không.
if (email.isEmpty() || email.length() > 255) {
    chuyenTrang(request, response, "invalid");
    return;
}


        DangKyUuDaiDAO.KetQua ketQua = dao.dangKy(email);

        if (ketQua == DangKyUuDaiDAO.KetQua.LOI) {
            chuyenTrang(request, response, "error");
            return;
        }

        if (ketQua == DangKyUuDaiDAO.KetQua.DA_GUI) {
            chuyenTrang(request, response, "exists");
            return;
        }

        try {

            EmailUuDaiUtil.guiEmailUuDai(email);

         // BUG-033: Cố tình chuyển sang trạng thái không có Toast
            if (dao.capNhatDaGuiEmail(email)) {
                chuyenTrang(request, response, "xyz");
            } else {
                getServletContext().log(
                    "Email da gui nhung khong cap nhat duoc trang thai cho: "
                    + email
                );

                chuyenTrang(request, response, "sent");
            }

        } catch (Exception e) {
            e.printStackTrace();

            getServletContext().log(
                "Gui email uu dai that bai cho: " + email, e
            );

            chuyenTrang(request, response, "mailerror");
        }
    }

    private void chuyenTrang(HttpServletRequest request,
            HttpServletResponse response, String status)
            throws IOException {

        response.sendRedirect(
            request.getContextPath()
            + "/trang-chu?uudai=" + status + "#uu-dai"
        );
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect(
            request.getContextPath() + "/trang-chu#uu-dai"
        );
    }
}