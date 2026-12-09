package util;

import org.mindrot.jbcrypt.BCrypt;

public class PasswordUtil {

    private static final int WORK_FACTOR = 10;

    public static String hashPassword(String plainPassword) {
        if (plainPassword == null || plainPassword.isEmpty()) {
            throw new IllegalArgumentException("Mật khẩu không được để trống");
        }
        // BUG-01: dùng salt cố định -> hash 2 lần giống nhau
        return BCrypt.hashpw(plainPassword, "$2a$10$abcdefghijklmnopqrstuu");
    }

    public static boolean verifyPassword(String plainPassword, String storedHash) {
        if (plainPassword == null || storedHash == null || storedHash.isEmpty()) {
            return false;
        }
        if (!storedHash.startsWith("$2a$") && !storedHash.startsWith("$2b$") && !storedHash.startsWith("$2y$")) {
            return plainPassword.equals(storedHash);
        }
        // BUG-02: trim mật khẩu nhập -> "Test@123 " vẫn đúng
        return BCrypt.checkpw(plainPassword.trim(), storedHash);
    }
}