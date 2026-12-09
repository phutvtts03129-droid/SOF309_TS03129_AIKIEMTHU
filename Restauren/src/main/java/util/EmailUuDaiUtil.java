package util;

import java.util.Properties;
import jakarta.mail.Authenticator;
import jakarta.mail.Message;
import jakarta.mail.PasswordAuthentication;
import jakarta.mail.Session;
import jakarta.mail.Transport;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;

public class EmailUuDaiUtil {

    public static void guiEmailUuDai(String emailNhan) throws Exception {

        String rawUser = System.getenv("NONGSAN_MAIL_USERNAME");
        String rawPass = System.getenv("NONGSAN_MAIL_APP_PASSWORD");

        final String emailGui = (rawUser != null) ? rawUser.trim() : "";
        final String matKhauUngDung = (rawPass != null) ? rawPass.replaceAll("\\s+", "") : "";

        if (emailGui.isEmpty() || matKhauUngDung.isEmpty()) {
            throw new IllegalStateException(
                    "Chua cau hinh Gmail App Password trong bien moi truong.");
        }

        Properties props = new Properties();
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.starttls.required", "true");
        props.put("mail.smtp.ssl.trust", "smtp.gmail.com");
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.connectiontimeout", "10000");
        props.put("mail.smtp.timeout", "10000");
        props.put("mail.smtp.writetimeout", "10000");

        Session session = Session.getInstance(props, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(emailGui, matKhauUngDung);
            }
        });

        MimeMessage message = new MimeMessage(session);
        message.setFrom(new InternetAddress(emailGui, "Nong San Xanh", "UTF-8"));
        message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(emailNhan.trim()));
        message.setSubject("Đăng ký nhận ưu đãi thành công - Nông Sản Xanh", "UTF-8");

        String html =
                "<div style='font-family:Arial,sans-serif;max-width:600px;"
                + "margin:auto;padding:28px;border:1px solid #e5e7eb;"
                + "border-radius:14px;color:#26352b'>"
                + "<h2 style='color:#21843b'>Nông Sản Xanh</h2>"
                + "<h3>Đăng ký nhận ưu đãi thành công!</h3>"
                + "<p>Cảm ơn bạn đã đăng ký nhận thông tin ưu đãi từ Nông Sản Xanh.</p>"
                + "<p>Mã giảm giá 10% dành cho đơn hàng đầu tiên của bạn:</p>"
                + "<div style='background:#eef8ef;padding:22px;"
                + "text-align:center;border-radius:10px'>"
                + "<div style='font-size:13px;color:#52715a'>MÃ GIẢM GIÁ</div>"
                + "<div style='font-size:30px;font-weight:bold;"
                + "letter-spacing:2px;color:#21843b'>NONGSAN10</div>"
                + "<div style='font-size:20px;font-weight:bold;"
                + "color:#21843b'>GIẢM 10%</div>"
                + "</div>"
                + "<p>Nhập mã <b>NONGSAN10</b> khi đặt đơn hàng đầu tiên để nhận ưu đãi.</p>"
                + "<p>Cảm ơn bạn đã đồng hành cùng Nông Sản Xanh!</p>"
                + "</div>";

        message.setContent(html, "text/html; charset=UTF-8");
        Transport.send(message);
    }
}