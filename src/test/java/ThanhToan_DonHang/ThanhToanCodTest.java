package ThanhToan_DonHang;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.time.Duration;
import java.util.List;

import org.openqa.selenium.By;
import org.openqa.selenium.Dimension;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.StaleElementReferenceException;
import org.openqa.selenium.TimeoutException;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.chrome.ChromeDriver;
import org.openqa.selenium.chrome.ChromeOptions;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;
import org.testng.Assert;
import org.testng.annotations.AfterClass;
import org.testng.annotations.BeforeClass;
import org.testng.annotations.Test;

import testutil.ChromeFactory;

/**
 * F19 - Thanh toan COD & hoan tat don hang (TC176 -> TC187).
 *
 * Tuy chon chay:
 *  -DtaoDonThat=true   : thuc hien dat don COD that (TC177 -> TC183, TC185 -> TC187)
 *  -DkiemTraDb=true   : ket noi SQL Server kiem tra bang DonHang & ChiTietDonHang
 *  -DdbUrl=... -DdbUser=... -DdbPass=...
 */
public class ThanhToanCodTest {

    private WebDriver driver;
    private WebDriverWait wait;
    private JavascriptExecutor js;

    private static final String BASE_URL =
            System.getProperty("baseUrl", "http://localhost:8080/Restauren");

    private static final boolean TAO_DON_THAT = Boolean.getBoolean("taoDonThat");
    private static final boolean KIEM_TRA_DB = Boolean.getBoolean("kiemTraDb");

    private static final String DB_URL = System.getProperty(
            "dbUrl",
            "jdbc:sqlserver://localhost:1433;databaseName=QuanLyNongNghiep;encrypt=true;trustServerCertificate=true"
    );
    private static final String DB_USER = System.getProperty("dbUser", "sa");
    private static final String DB_PASS = System.getProperty("dbPass", "123456");

    private static final String TAI_KHOAN = "thanhtu99";
    private static final String MAT_KHAU = "123456";

    private boolean isHeadlessRun() {
        return Boolean.parseBoolean(System.getProperty("headless", "false"))
                || System.getenv("CI") != null;
    }

    @BeforeClass
    public void setUp() {
        boolean isHeadless = isHeadlessRun();

        try {
            ChromeOptions options = ChromeFactory.createOptions();
            driver = new ChromeDriver(options);
        } catch (NoSuchMethodError | Exception ignored) {
            driver = ChromeFactory.createDriver();
        }

        if (!isHeadless) {
            driver.manage().window().maximize();
        }

        wait = new WebDriverWait(driver, Duration.ofSeconds(20));
        wait.ignoring(StaleElementReferenceException.class);
        js = (JavascriptExecutor) driver;

        System.out.println("===== BAT DAU TEST F19 - THANH TOAN COD =====");
        dangNhapKhachHang();
    }

    @AfterClass(alwaysRun = true)
    public void tearDown() {
        if (driver != null) {
            driver.quit();
        }
        System.out.println("===== KET THUC TEST F19 - THANH TOAN COD =====");
    }

    // =====================================================
    // HAM HO TRO
    // =====================================================

    private void open(String path) {
        driver.get(BASE_URL + path);
    }

    private void moTrangThanhToan(String query) {
        open("/thanh-toan" + query);
        waitVisible("#tenNhan");
        waitVisible("#map");
        wait.until(d -> Boolean.TRUE.equals(
                js.executeScript("return typeof window.map !== 'undefined';")
        ));
    }

    private WebElement find(String css) {
        return driver.findElement(By.cssSelector(css));
    }

    private WebElement waitVisible(String css) {
        return wait.until(ExpectedConditions.visibilityOfElementLocated(By.cssSelector(css)));
    }

    private void type(String css, String value) {
        WebElement el = waitVisible(css);
        el.clear();
        el.sendKeys(value);
    }

    private void safeClick(String css) {
        WebElement el = wait.until(ExpectedConditions.elementToBeClickable(By.cssSelector(css)));
        js.executeScript("arguments[0].scrollIntoView({block:'center'});", el);
        try {
            el.click();
        } catch (Exception e) {
            js.executeScript("arguments[0].click();", el);
        }
    }

    private String valueOf(String css) {
        return find(css).getAttribute("value");
    }

    private String textOf(String css) {
        return find(css).getText().trim();
    }

    private int parseVnd(String text) {
        int idx = text.indexOf('₫');
        String beforeDong = idx >= 0 ? text.substring(0, idx) : text;
        String digits = beforeDong.replaceAll("[^0-9]", "");
        return digits.isEmpty() ? 0 : Integer.parseInt(digits);
    }

    private int getTonKhoHienThi() {
        String khoText = find(".sum-body .small.text-muted").getText().trim();
        String digits = khoText.replaceAll("[^0-9]", "");
        return digits.isEmpty() ? -1 : Integer.parseInt(digits);
    }

    private void chonViTriBanDo() {
        WebElement map = waitVisible("#map");
        js.executeScript("arguments[0].scrollIntoView({block:'center'});", map);
        new Actions(driver)
                .moveToElement(map, 110, 70)
                .click()
                .perform();
        wait.until(d -> !valueOf("#viDo").isEmpty() && !valueOf("#kinhDo").isEmpty());
    }

    private void dienThongTinDatCodHopLe(String ten, String sdt, String diaChi, boolean batXuatHoaDon) {
        type("#tenNhan", ten);
        type("#sdt", sdt);
        chonViTriBanDo();

        // Dien lai dia chi sau reverseGeocode de tranh bi de len
        type("#diaChi", diaChi);

        if (!find("#cod").isSelected()) {
            safeClick("label[for='cod'], #cod");
        }

        WebElement cbHd = find("#xuatHoaDon");
        if (cbHd.isSelected() != batXuatHoaDon) {
            safeClick("label[for='xuatHoaDon'], #xuatHoaDon");
        }
    }

    private String layMaDonTuTrangThanhCong() {
        waitVisible(".ok-card");
        String maText = textOf(".ok-card .ma");
        return maText.replace("#", "").trim();
    }

    private boolean isLit() {
        String cls = driver.findElement(By.tagName("body")).getAttribute("class");
        return cls != null && cls.contains("lit");
    }

    private void turnOnLamp(String formCss) {
        if (isLit()) {
            waitVisible(formCss);
            return;
        }
        for (int i = 0; i < 2 && !isLit(); i++) {
            wait.until(ExpectedConditions.elementToBeClickable(By.id("shadeBody")));
            safeClick("#shadeBody");
            try {
                new WebDriverWait(driver, Duration.ofSeconds(5)).until(d -> isLit());
            } catch (TimeoutException ignored) {
            }
        }
        wait.until(d -> isLit());
        waitVisible(formCss);
    }

    private void waitFormReady(String css) {
        wait.until(d -> (Boolean) js.executeScript(
                "var s = getComputedStyle(document.querySelector(arguments[0]));"
                        + "return parseFloat(s.opacity) >= 0.99 "
                        + "&& (s.transform === 'none' || s.transform === 'matrix(1, 0, 0, 1, 0, 0)');",
                css
        ));
    }

    private void dangNhapKhachHang() {
        open("/logout");
        open("/dang-nhap");

        turnOnLamp("#login");
        waitFormReady("#login");

        type("#account", TAI_KHOAN);
        type("#password", MAT_KHAU);

        String urlTruoc = driver.getCurrentUrl();
        safeClick("#login form button[type='submit']");

        try {
            new WebDriverWait(driver, Duration.ofSeconds(3))
                    .until(d -> !d.getCurrentUrl().equals(urlTruoc));
        } catch (TimeoutException e) {
            js.executeScript("document.querySelector('#login form').requestSubmit();");
        }

        wait.until(d -> d.getCurrentUrl().contains("trang-chu"));
    }

    // =====================================================
    // F19 - THANH TOAN COD & HOAN TAT DON HANG (TC176 -> TC187)
    // =====================================================

    // TC176: Mac dinh chon COD
    @Test(priority = 176)
    public void TC176_MacDinhChonCOD() {
        moTrangThanhToan("?id=1");

        Assert.assertTrue(find("#cod").isSelected(),
                "Phuong thuc COD phai duoc chon mac dinh");
        Assert.assertFalse(find("#banking").isSelected(),
                "Phuong thuc BANKING khong duoc chon mac dinh");
        Assert.assertFalse(find("#bankBox").getAttribute("class").contains("show"),
                "Khung ngan hang phai an mac dinh");
    }

    // TC177: Dat hang COD thanh cong
    @Test(priority = 177)
    public void TC177_DatHangCODThanhCong() {
        moTrangThanhToan("?id=1");
        dienThongTinDatCodHopLe("Võ Thanh Tú", "0912345678", "123 Nguyen Hue, Quan 1, TP.HCM", false);

        if (!TAO_DON_THAT) {
            return;
        }

        safeClick("#btnOrder");
        String maDon = layMaDonTuTrangThanhCong();

        Assert.assertFalse(maDon.isEmpty(), "Phai hien thi ma don hang");
        Assert.assertTrue(textOf(".ok-card h2").contains("Đặt hàng thành công"),
                "Phai hien thi the Dat hang thanh cong!");

        List<WebElement> milestones = driver.findElements(By.cssSelector(".ok-card .track .st"));
        Assert.assertEquals(milestones.size(), 4, "Phai co 4 moc theo doi don hang");
        Assert.assertTrue(milestones.get(0).getAttribute("class").contains("on"),
                "Moc dau tien (Cho xac nhan) phai dang sang");

        List<WebElement> steps = driver.findElements(By.cssSelector(".steps .s"));
        Assert.assertTrue(steps.get(2).getAttribute("class").contains("now"),
                "Buoc 3 'Hoan tat' phai duoc to sang");
    }

    // TC178: Form bi an sau khi dat thanh cong
    @Test(priority = 178)
    public void TC178_FormBiAnSauKhiDatThanhCong() {
        moTrangThanhToan("?id=1");
        dienThongTinDatCodHopLe("Võ Thanh Tú", "0912345678", "45 Le Loi, Quan 1, TP.HCM", false);

        if (!TAO_DON_THAT) {
            return;
        }

        safeClick("#btnOrder");
        waitVisible(".ok-card");

        Assert.assertEquals(driver.findElements(By.id("formThanhToan")).size(), 0,
                "Form thong tin phai bi an sau khi dat thanh cong");
        Assert.assertEquals(driver.findElements(By.cssSelector(".qty")).size(), 0,
                "Khong con nut +/- sau khi dat thanh cong");
        Assert.assertEquals(driver.findElements(By.id("btnOrder")).size(), 0,
                "Khong con nut Dat hang ngay sau khi dat thanh cong");
        Assert.assertTrue(textOf(".sum-body").contains("Số lượng:"),
                "Khoi don hang phai hien thi So luong: N");
    }

    // TC179: Nut "Xem don hang cua toi"
    @Test(priority = 179)
    public void TC179_NutXemDonHangCuaToi() {
        moTrangThanhToan("?id=1");
        dienThongTinDatCodHopLe("Võ Thanh Tú", "0912345678", "123 Nguyen Hue, Quan 1, TP.HCM", false);

        if (!TAO_DON_THAT) {
            return;
        }

        safeClick("#btnOrder");
        String maDon = layMaDonTuTrangThanhCong();

        safeClick(".ok-card a[href*='don-hang-cua-toi']");
        wait.until(d -> d.getCurrentUrl().contains("don-hang-cua-toi"));
        Assert.assertTrue(driver.getCurrentUrl().contains("don-hang-cua-toi"));
        Assert.assertTrue(driver.getPageSource().contains(maDon),
                "Trang don hang cua toi phai hien thi ma don #" + maDon);
    }

    // TC180: Nut "Ve trang chu"
    @Test(priority = 180)
    public void TC180_NutVeTrangChu() {
        moTrangThanhToan("?id=1");
        dienThongTinDatCodHopLe("Võ Thanh Tú", "0912345678", "123 Nguyen Hue, Quan 1, TP.HCM", false);

        if (!TAO_DON_THAT) {
            return;
        }

        safeClick("#btnOrder");
        waitVisible(".ok-card");

        safeClick(".ok-card a[href*='trang-chu']");
        wait.until(d -> d.getCurrentUrl().contains("trang-chu"));
        Assert.assertTrue(driver.getCurrentUrl().contains("trang-chu"));
    }

    // TC181: Yeu cau xuat hoa don
    @Test(priority = 181)
    public void TC181_YeuCauXuatHoaDon() {
        moTrangThanhToan("?id=1");
        dienThongTinDatCodHopLe("Võ Thanh Tú", "0912345678", "123 Nguyen Hue, Quan 1, TP.HCM", true);

        Assert.assertEquals(valueOf("#xuatHoaDon"), "true");

        if (!TAO_DON_THAT) {
            js.executeScript(
                    "window.__xuatHoaDonVal = null;"
                            + "var f = document.getElementById('formThanhToan');"
                            + "f.addEventListener('submit', function(e){"
                            + "  var cb = f.querySelector('[name=\"xuatHoaDon\"]:checked');"
                            + "  window.__xuatHoaDonVal = cb ? cb.value : null;"
                            + "  e.preventDefault();"
                            + "});"
            );
            safeClick("#btnOrder");
            Assert.assertEquals(js.executeScript("return window.__xuatHoaDonVal;"), "true");
            return;
        }

        safeClick("#btnOrder");
        String maDon = layMaDonTuTrangThanhCong();
        Assert.assertFalse(maDon.isEmpty());
    }

    // TC182: Ton kho giam sau khi dat
    @Test(priority = 182)
    public void TC182_TonKhoGiamSauKhiDat() {
        moTrangThanhToan("?id=1&soLuong=2");
        int tonTruoc = getTonKhoHienThi();
        Assert.assertTrue(tonTruoc >= 2, "Can ton kho >= 2 de test dat 2 san pham. Hien tai: " + tonTruoc);

        dienThongTinDatCodHopLe("Võ Thanh Tú", "0912345678", "123 Nguyen Hue, Quan 1, TP.HCM", false);

        if (!TAO_DON_THAT) {
            return;
        }

        safeClick("#btnOrder");
        waitVisible(".ok-card");

        moTrangThanhToan("?id=1");
        int tonSau = getTonKhoHienThi();
        Assert.assertEquals(tonSau, tonTruoc - 2,
                "Ton kho phai giam dung 2. Truoc: " + tonTruoc + ", Sau: " + tonSau);
    }

    // TC183: Hien thi loi tu server
    @Test(priority = 183)
    public void TC183_HienThiLoiTuServer() {
        moTrangThanhToan("?id=1&soLuong=1");

        // Gan soLuongHidden vuot ton kho (vd 999999) de ThanhToanServlet.doPost tra ve errorMsg
        js.executeScript("document.getElementById('soLuongHidden').value = '999999';");
        dienThongTinDatCodHopLe("Võ Thanh Tú", "0912345678", "123 Nguyen Hue, Quan 1, TP.HCM", false);

        safeClick("#btnOrder");

        WebElement errBox = waitVisible(".err");
        Assert.assertTrue(errBox.isDisplayed(), "Khoi loi mau do (.err) phai hien thi");
        Assert.assertNotNull(errBox.findElement(By.cssSelector("i.bi-exclamation-triangle-fill")));
        Assert.assertFalse(errBox.getText().trim().isEmpty(), "Noi dung loi phai hien thi");
    }

    // TC184: Nut dat hang tren mobile va desktop
    @Test(priority = 184)
    public void TC184_NutDatHangTrenMobileVaDesktop() {
        // 1. Desktop: nut #btnOrder gui cung form
        if (!isHeadlessRun()) {
            driver.manage().window().setSize(new Dimension(1366, 900));
        }
        moTrangThanhToan("?id=1");
        type("#tenNhan", "Nguyen Van A");
        type("#sdt", "123"); // loi SDT -> kiem tra cung validation
        safeClick("#btnOrder");
        wait.until(d -> {
            String t = d.findElement(By.id("toast")).getAttribute("textContent");
            return t != null && t.contains("Số điện thoại phải gồm 10 chữ số");
        });

        // 2. Mobile: nut submit cuoi form (d-lg-none) gui cung form
        driver.manage().window().setSize(new Dimension(390, 844));
        moTrangThanhToan("?id=1");
        type("#tenNhan", ""); // loi ho ten -> kiem tra cung validation
        safeClick("#formThanhToan button.btn-order[type='submit']");
        wait.until(d -> {
            String t = d.findElement(By.id("toast")).getAttribute("textContent");
            return t != null && t.contains("Vui lòng nhập họ tên");
        });

        if (!isHeadlessRun()) {
            driver.manage().window().maximize();
        }
    }

    // TC185: Don COD luu dung phuong thuc va trang thai
    @Test(priority = 185)
    public void TC185_DonCODLuuDungPhuongThucVaTrangThai() throws Exception {
        if (!TAO_DON_THAT) {
            return;
        }

        moTrangThanhToan("?id=1&soLuong=1");
        dienThongTinDatCodHopLe("Võ Thanh Tú", "0912345678", "123 Nguyen Hue, Quan 1, TP.HCM", false);
        safeClick("#btnOrder");
        String maDon = layMaDonTuTrangThanhCong();

        if (!KIEM_TRA_DB) {
            return;
        }

        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
             PreparedStatement ps = conn.prepareStatement("SELECT * FROM DonHang WHERE ma_don = ?")) {
            ps.setString(1, maDon);
            try (ResultSet rs = ps.executeQuery()) {
                Assert.assertTrue(rs.next(), "Khong tim thay ban ghi DonHang ma_don = " + maDon);
                Assert.assertEquals(rs.getString("phuong_thuc_tt"), "COD");
                Assert.assertNotNull(rs.getTimestamp("ngay_dat"));
                Assert.assertFalse(rs.getString("trang_thai").trim().isEmpty());
            }
        }
    }

    // TC186: Tong tien don bang don gia nhan so luong
    @Test(priority = 186)
    public void TC186_TongTienDonBangDonGiaNhanSoLuong() throws Exception {
        moTrangThanhToan("?id=1&soLuong=3");
        int donGia = parseVnd(textOf(".item small"));
        int tongHienThi = parseVnd(textOf("#sumTotal"));
        Assert.assertEquals(tongHienThi, donGia * 3, "Tong tien tren UI phai bang donGia * 3");

        if (!TAO_DON_THAT) {
            return;
        }

        dienThongTinDatCodHopLe("Võ Thanh Tú", "0912345678", "123 Nguyen Hue, Quan 1, TP.HCM", false);
        safeClick("#btnOrder");
        String maDon = layMaDonTuTrangThanhCong();

        if (!KIEM_TRA_DB) {
            return;
        }

        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS)) {
            try (PreparedStatement ps = conn.prepareStatement("SELECT tong_tien FROM DonHang WHERE ma_don = ?")) {
                ps.setString(1, maDon);
                try (ResultSet rs = ps.executeQuery()) {
                    Assert.assertTrue(rs.next());
                    Assert.assertEquals(rs.getLong("tong_tien"), (long) donGia * 3);
                }
            }
            try (PreparedStatement ps2 = conn.prepareStatement(
                    "SELECT so_luong, don_gia FROM ChiTietDonHang WHERE ma_don = ?")) {
                ps2.setString(1, maDon);
                try (ResultSet rs2 = ps2.executeQuery()) {
                    Assert.assertTrue(rs2.next());
                    Assert.assertEquals(rs2.getInt("so_luong"), 3);
                    Assert.assertEquals(rs2.getLong("don_gia"), (long) donGia);
                }
            }
        }
    }

    // TC187: Don luu toa do va quang duong giao
    @Test(priority = 187)
    public void TC187_DonLuuToaDoVaQuangDuongGiao() throws Exception {
        moTrangThanhToan("?id=1&soLuong=1");
        dienThongTinDatCodHopLe("Võ Thanh Tú", "0912345678", "123 Nguyen Hue, Quan 1, TP.HCM", false);

        String viDoUi = valueOf("#viDo");
        String kinhDoUi = valueOf("#kinhDo");
        Assert.assertFalse(viDoUi.isEmpty());
        Assert.assertFalse(kinhDoUi.isEmpty());

        if (!TAO_DON_THAT) {
            return;
        }

        safeClick("#btnOrder");
        String maDon = layMaDonTuTrangThanhCong();

        if (!KIEM_TRA_DB) {
            return;
        }

        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
             PreparedStatement ps = conn.prepareStatement(
                     "SELECT vi_do, kinh_do, khoang_cach_km, thoi_gian_phut FROM DonHang WHERE ma_don = ?")) {
            ps.setString(1, maDon);
            try (ResultSet rs = ps.executeQuery()) {
                Assert.assertTrue(rs.next());
                Assert.assertEquals(rs.getDouble("vi_do"), Double.parseDouble(viDoUi), 0.01);
                Assert.assertEquals(rs.getDouble("kinh_do"), Double.parseDouble(kinhDoUi), 0.01);
                Assert.assertTrue(rs.getDouble("khoang_cach_km") > 0);
                Assert.assertTrue(rs.getInt("thoi_gian_phut") >= 1);
            }
        }
    }
}
