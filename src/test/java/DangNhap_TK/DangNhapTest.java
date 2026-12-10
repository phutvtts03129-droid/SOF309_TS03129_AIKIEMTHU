package DangNhap_TK;

import java.io.File;
import java.math.BigDecimal;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.time.Duration;
import java.util.UUID;

import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.Keys;
import org.openqa.selenium.OutputType;
import org.openqa.selenium.StaleElementReferenceException;
import org.openqa.selenium.TakesScreenshot;
import org.openqa.selenium.TimeoutException;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.chrome.ChromeDriver;
import org.openqa.selenium.chrome.ChromeOptions;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;
import org.testng.Assert;
import org.testng.ITestResult;
import org.testng.SkipException;
import org.testng.annotations.AfterClass;
import org.testng.annotations.AfterMethod;
import org.testng.annotations.BeforeClass;
import org.testng.annotations.Test;

import dao.UserDAO;
import model.User;
import testutil.ChromeFactory;

/**
 * F14 - Dang nhap bang tai khoan (TC-106 -> TC-124).
 * Ten ham = ma TC trong bang test case de de doi chieu.
 *
 * Du lieu co san trong DB can co:
 *   thanhtu99 / 123456 (CUSTOMER), thanhtu99@gmail.com
 *   admin / admin123 (ADMIN), admin@gmail.com
 *   mai_tester / 123456 (EMPLOYEE)
 */
public class DangNhapTest {

    private WebDriver driver;
    private WebDriverWait wait;
    private JavascriptExecutor js;

    private static final String BASE_URL =
            System.getProperty("baseUrl", "http://localhost:8080/Restauren");

    private static final String ERR_LOGIN = "Tai khoan hoac mat khau khong dung";

    // Tai khoan tam de test truong hop bi khoa (khong dung vao tai khoan that)
    private static final String LOCK_USER =
            "lock" + UUID.randomUUID().toString().substring(0, 8);

    private static final String LOCK_PASS = "123456";

    private UserDAO dao;

    // =====================================================
    // 1. KHOI TAO CHROME
    // =====================================================

    @BeforeClass
    public void setUp() {
        boolean isHeadless = Boolean.parseBoolean(System.getProperty("headless", "false"))
                || System.getenv("CI") != null;

        try {
            ChromeOptions options = ChromeFactory.createOptions();

            if (isHeadless) {
                // Bat buoc tren runner Linux cua GitHub
                options.addArguments(
                        "--headless=new",
                        "--no-sandbox",
                        "--disable-dev-shm-usage",
                        "--disable-gpu",
                        "--window-size=1920,1080"
                );
            }

            driver = new ChromeDriver(options);
        } catch (NoSuchMethodError | Exception ignored) {
            driver = ChromeFactory.createDriver();
        }

        if (!isHeadless) {
            driver.manage().window().maximize();
        }

        wait = new WebDriverWait(driver, Duration.ofSeconds(20));

        // Trang load lai sau khi POST -> element cu bi stale, cho thu lai
        wait.ignoring(StaleElementReferenceException.class);

        js = (JavascriptExecutor) driver;

        dao = new UserDAO();
    }

    @AfterClass(alwaysRun = true)
    public void tearDown() {

        if (driver != null) {
            driver.quit();
        }

        // Xoa tai khoan tam
        try {
            User u = dao.getAllUsers().stream()
                    .filter(x -> LOCK_USER.equals(x.getUsername()))
                    .findFirst()
                    .orElse(null);

            if (u != null) {
                dao.deleteUser(u.getId());
            }
        } catch (Exception ignored) {
        }
    }

  @AfterMethod(alwaysRun = true)
public void ghiLogKhiLoi(ITestResult result) {

    if (result.getStatus() != ITestResult.FAILURE || driver == null) {
        return;
    }

    try {
        System.out.println("[FAIL] " + result.getName() + " | URL = " + driver.getCurrentUrl());

        String text = bodyText();
        System.out.println("[FAIL] Body (cuoi): "
                + text.substring(Math.max(0, text.length() - 600)).replace("\n", " | "));

        for (WebElement e : driver.findElements(
                By.cssSelector(".error, .alert, .alert-danger, .msg, .success, [class*='err']"))) {
            System.out.println("[FAIL] Thong bao tren trang: " + e.getText());
        }

        File src = ((TakesScreenshot) driver).getScreenshotAs(OutputType.FILE);
        Path dir = Paths.get("target", "screenshots");
        Files.createDirectories(dir);
        Files.copy(src.toPath(), dir.resolve(result.getName() + ".png"),
                StandardCopyOption.REPLACE_EXISTING);
    } catch (Exception ignored) {
    }
}

    // =====================================================
    // 2. CAC HAM HO TRO
    // =====================================================

    private void open(String path) {
        driver.get(BASE_URL + path);
    }

    private WebElement find(String css) {
        return driver.findElement(By.cssSelector(css));
    }

    private WebElement waitVisible(String css) {
        return wait.until(
                ExpectedConditions.visibilityOfElementLocated(By.cssSelector(css)));
    }

    private void type(String css, String value) {
        WebElement element = waitVisible(css);
        element.clear();
        element.sendKeys(value);
    }

    private void safeClick(String css) {

        WebElement element = wait.until(
                ExpectedConditions.elementToBeClickable(By.cssSelector(css)));

        js.executeScript("arguments[0].scrollIntoView({block:'center'});", element);

        try {
            element.click();
        } catch (Exception e) {
            js.executeScript("arguments[0].click()", element);
        }
    }

    private String bodyText() {
        return find("body").getText();
    }

    private boolean isValid(String css) {
        return (Boolean) js.executeScript(
                "return arguments[0].checkValidity()", find(css));
    }

    private void resetSession() {
        open("/logout");
    }

    private void waitUrlContains(String text) {
        wait.until(d -> d.getCurrentUrl().contains(text));
    }

    private void waitBodyContains(String text) {
        wait.until(d -> d.findElement(By.tagName("body")).getText().contains(text));
    }

    // =====================================================
    // 3. BAT DEN VA MO TRANG
    // =====================================================

    private boolean isLit() {
        String cls = driver.findElement(By.tagName("body")).getAttribute("class");
        return cls != null && cls.contains("lit");
    }

    private void turnOnLamp(String formCss) {

        // login.jsp luu trang thai den trong sessionStorage va tu them class "lit"
        // luc DOMContentLoaded -> neu da sang thi KHONG bam nua (bam se TAT den)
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

    // Cho hieu ung hien form (opacity 0 -> 1, dich chuyen len) chay xong,
    // tranh bam nut luc form dang truot lam click bi lech
    private void waitFormReady(String css) {

        wait.until(d -> (Boolean) js.executeScript(
                "var s = getComputedStyle(document.querySelector(arguments[0]));"
                        + "return parseFloat(s.opacity) >= 0.99 "
                        + "&& (s.transform === 'none' || s.transform === 'matrix(1, 0, 0, 1, 0, 0)');",
                css
        ));
    }

    private void openLogin() {
        open("/dang-nhap");
        turnOnLamp("#login");
        waitFormReady("#login");
    }

    private void fillLogin(String account, String password) {
        type("#account", account);
        type("#password", password);
    }

    private void submitLogin() {

        String urlTruoc = driver.getCurrentUrl();

        safeClick("#login form button[type='submit']");

        // Neu bam xong ma trang khong doi (click bi truot) -> gui lai bang requestSubmit().
        // requestSubmit() van kiem tra HTML5 (required) nhu bam nut that,
        // nen cac TC bo trong o (TC113, TC121) van dung: form khong duoc gui.
        try {
            new WebDriverWait(driver, Duration.ofSeconds(3))
                    .until(d -> !d.getCurrentUrl().equals(urlTruoc));
        } catch (TimeoutException e) {
            js.executeScript("document.querySelector('#login form').requestSubmit();");
        }
    }

    // Thoat phien cu -> mo trang dang nhap -> nhap -> bam Dang nhap
    private void dangNhap(String account, String password) {
        resetSession();
        openLogin();
        fillLogin(account, password);
        submitLogin();
    }

    private void assertDangNhapThatBai() {

        waitBodyContains(ERR_LOGIN);

        Assert.assertTrue(
                bodyText().contains(ERR_LOGIN),
                "Phai hien thong bao sai thong tin dang nhap"
        );

        Assert.assertFalse(
                driver.getCurrentUrl().contains("trang-chu")
                        || driver.getCurrentUrl().contains("/admin")
                        || driver.getCurrentUrl().contains("/nhan-vien"),
                "Dang nhap that bai thi khong duoc vao he thong. URL: " + driver.getCurrentUrl()
        );
    }

    // =====================================================
    // 4. F14 - DANG NHAP BANG TAI KHOAN
    // =====================================================

    // TC-106 - Hien thi trang dang nhap
    @Test(priority = 106)
    public void TC106_HienThiTrangDangNhap() {

        resetSession();
        openLogin();

        Assert.assertTrue(
                waitVisible("label[for='account']").getText().contains("Username hoặc Email")
        );
        Assert.assertTrue(waitVisible("#account").isDisplayed());
        Assert.assertTrue(waitVisible("#password").isDisplayed());

        Assert.assertTrue(
                waitVisible("#login form button[type='submit']").getText().contains("Đăng nhập")
        );

        Assert.assertTrue(waitVisible("a.google").isDisplayed());

        Assert.assertTrue(
                waitVisible(".reg a").getText().contains("Đăng ký ngay")
        );
    }

    // TC-107 - Dang nhap khach hang bang username
    @Test(priority = 107)
    public void TC107_DangNhapKhachHangBangUsername() {

        dangNhap("thanhtu99", "123456");

        waitUrlContains("trang-chu");

        Assert.assertTrue(
                driver.getCurrentUrl().contains("trang-chu"),
                "Khach hang phai ve trang chu. URL: " + driver.getCurrentUrl()
        );
    }

    // TC-108 - Dang nhap bang email
    @Test(priority = 108)
    public void TC108_DangNhapBangEmail() {

        dangNhap("thanhtu99@gmail.com", "123456");

        waitUrlContains("trang-chu");

        Assert.assertTrue(
                driver.getCurrentUrl().contains("trang-chu"),
                "Dang nhap bang email phai ve trang chu. URL: " + driver.getCurrentUrl()
        );
    }

    // TC-109 - Dang nhap admin
    @Test(priority = 109)
    public void TC109_DangNhapAdmin() {

        dangNhap("admin", "admin123");

        waitUrlContains("/admin");

        Assert.assertTrue(
                driver.getCurrentUrl().contains("/admin"),
                "Admin phai vao khu quan tri. URL: " + driver.getCurrentUrl()
        );
    }

    // TC-110 - Dang nhap nhan vien
    @Test(priority = 110)
    public void TC110_DangNhapNhanVien() {

        dangNhap("mai_tester", "123456");

        waitUrlContains("/nhan-vien");

        Assert.assertTrue(
                driver.getCurrentUrl().contains("/nhan-vien"),
                "Nhan vien phai vao /nhan-vien. URL: " + driver.getCurrentUrl()
        );
    }

    // TC-111 - Sai mat khau
    @Test(priority = 111)
    public void TC111_SaiMatKhau() {

        dangNhap("thanhtu99", "saimk");

        assertDangNhapThatBai();
    }

    // TC-112 - Tai khoan khong ton tai
    @Test(priority = 112)
    public void TC112_TaiKhoanKhongTonTai() {

        dangNhap("khongco", "123456");

        assertDangNhapThatBai();
    }

    // TC-113 - Bo trong ca 2 o -> trinh duyet chan gui form
    @Test(priority = 113)
    public void TC113_BoTrongThongTin() {

        resetSession();
        openLogin();

        type("#account", "");
        type("#password", "");

        submitLogin();

        Assert.assertFalse(isValid("#account"), "Username bat buoc nhap");
        Assert.assertFalse(isValid("#password"), "Mat khau bat buoc nhap");
        Assert.assertNotNull(find("#account").getAttribute("required"));
        Assert.assertNotNull(find("#password").getAttribute("required"));

        Assert.assertTrue(
                driver.getCurrentUrl().contains("dang-nhap"),
                "Form khong duoc gui di. URL: " + driver.getCurrentUrl()
        );
    }

    // TC-114 - Chuoi SQL injection
    @Test(priority = 114)
    public void TC114_SqlInjection() {

        String payload = "' OR '1'='1";

        resetSession();
        openLogin();
        fillLogin(payload, payload);

        Assert.assertEquals(find("#account").getAttribute("value"), payload);
        Assert.assertEquals(find("#password").getAttribute("value"), payload);

        submitLogin();

        // Form gui di -> URL doi tu /dang-nhap sang /login (action cua form).
        // Neu sau 5 giay van o /dang-nhap thi click chua gui duoc form -> gui lai bang JS.
        try {
            new WebDriverWait(driver, Duration.ofSeconds(5))
                    .until(d -> !d.getCurrentUrl().contains("dang-nhap"));
        } catch (TimeoutException e) {
            js.executeScript("document.querySelector('#login form').requestSubmit();");
        }

        // Cho den khi thay thong bao loi dang nhap HOAC trang loi cua server
        wait.until(d -> {
            String t = d.findElement(By.tagName("body")).getText();
            return t.contains(ERR_LOGIN)
                    || t.contains("HTTP Status")
                    || t.contains("Exception");
        });

        String text = bodyText();

        Assert.assertFalse(
                text.contains("HTTP Status") || text.contains("Exception"),
                "Server tra ve trang loi khi nhap chuoi SQL injection: " + text
        );

        assertDangNhapThatBai();
    }

    // TC-115 - Admin duoc chuyen ve trang quan tri
    @Test(priority = 115)
    public void TC115_AdminVeTrangQuanTri() {

        dangNhap("admin", "admin123");

        waitUrlContains("/admin");

        String url = driver.getCurrentUrl();

        Assert.assertTrue(url.contains("/admin"), "URL: " + url);
        Assert.assertFalse(url.contains("trang-chu"), "Admin khong ve trang khach hang. URL: " + url);
    }

    // TC-116 - Nhan vien duoc chuyen ve khu lam viec, khong vao duoc trang quan tri
    @Test(priority = 116)
    public void TC116_NhanVienVeKhuLamViec() {

        dangNhap("mai_tester", "123456");

        waitUrlContains("/nhan-vien");

        Assert.assertTrue(driver.getCurrentUrl().contains("/nhan-vien"));

        open("/admin");

        waitUrlContains("trang-chu");

        Assert.assertTrue(
                driver.getCurrentUrl().contains("trang-chu"),
                "Nhan vien khong duoc vao trang quan tri. URL: " + driver.getCurrentUrl()
        );
    }

    // TC-117 - Khach hang ve trang khach, vao /admin/san-pham bi tu choi
    @Test(priority = 117)
    public void TC117_KhachHangVeTrangKhach() {

        dangNhap("thanhtu99", "123456");

        waitUrlContains("trang-chu");

        Assert.assertTrue(driver.getCurrentUrl().contains("trang-chu"));

        open("/admin/san-pham");

        waitUrlContains("trang-chu");

        Assert.assertTrue(
                driver.getCurrentUrl().contains("trang-chu"),
                "Khach hang khong duoc vao /admin/san-pham. URL: " + driver.getCurrentUrl()
        );
    }

    // TC-118 - Admin dang nhap bang email
    @Test(priority = 118)
    public void TC118_AdminDangNhapBangEmail() {

        dangNhap("admin@gmail.com", "admin123");

        waitUrlContains("/admin");

        Assert.assertTrue(
                driver.getCurrentUrl().contains("/admin"),
                "Admin dang nhap bang email phai vao khu quan tri. URL: " + driver.getCurrentUrl()
        );
    }

    // TC-119 - Admin nhap sai mat khau (da sua: truoc day nhap DUNG mat khau nen luon fail)
    @Test(priority = 119)
    public void TC119_AdminSaiMatKhau() {

        dangNhap("admin", "saimk");

        assertDangNhapThatBai();
    }

    // TC-120 - Tai khoan bi khoa khong dang nhap duoc
    @Test(priority = 120)
    public void TC120_TaiKhoanBiKhoa() {

        // Tao tai khoan tam roi khoa (khong dung vao thanhtu99 that)
        User tam = new User(
                "Nguyen Van Khoa",
                LOCK_USER,
                LOCK_USER + "@gmail.com",
                LOCK_PASS,
                "CUSTOMER",
                BigDecimal.ZERO
        );

        if (!dao.register(tam)) {
            throw new SkipException("Khong tao duoc tai khoan tam (kiem tra ket noi DB)");
        }

        User tao = dao.login(LOCK_USER, LOCK_PASS);
        Assert.assertNotNull(tao, "Truoc khi khoa phai dang nhap duoc");

        Assert.assertTrue(dao.toggleStatus(tao.getId(), true), "Khoa tai khoan");

        dangNhap(LOCK_USER, LOCK_PASS);

        assertDangNhapThatBai();
    }

    // TC-121 - Chi nhap username, bo trong mat khau
    @Test(priority = 121)
    public void TC121_BoTrongMatKhau() {

        resetSession();
        openLogin();

        type("#account", "thanhtu99");
        type("#password", "");

        submitLogin();

        Assert.assertFalse(isValid("#password"), "Mat khau bat buoc nhap");

        Assert.assertTrue(
                driver.getCurrentUrl().contains("dang-nhap"),
                "Form khong duoc gui di. URL: " + driver.getCurrentUrl()
        );
    }

    // TC-122 - Nhan Enter de gui form
    @Test(priority = 122)
    public void TC122_NhanEnterGuiForm() {

        resetSession();
        openLogin();

        type("#account", "thanhtu99");
        type("#password", "123456");

        waitVisible("#password").sendKeys(Keys.ENTER);

        waitUrlContains("trang-chu");

        Assert.assertTrue(
                driver.getCurrentUrl().contains("trang-chu"),
                "Nhan Enter phai gui form nhu bam nut. URL: " + driver.getCurrentUrl()
        );
    }

    // TC-123 - Lien ket sang trang dang ky
    @Test(priority = 123)
    public void TC123_LinkSangDangKy() {

        resetSession();
        openLogin();

        safeClick(".reg a");

        wait.until(d ->
                d.getCurrentUrl().contains("register")
                        || d.getCurrentUrl().contains("dang-ky")
        );

        Assert.assertTrue(
                driver.getCurrentUrl().contains("register")
                        || driver.getCurrentUrl().contains("dang-ky"),
                "Phai chuyen toi trang dang ky. URL: " + driver.getCurrentUrl()
        );
    }

    // TC-124 - Thong bao sau khi dang ky thanh cong (chi hien khi co msg=success)
    @Test(priority = 124)
    public void TC124_ThongBaoSauKhiDangKy() {

        resetSession();

        // Co msg=success -> hien khung xanh
        open("/login?msg=success");
        turnOnLamp("#login");

        waitVisible(".success");

        Assert.assertTrue(
                find(".success").getText().contains("Đăng ký thành công! Vui lòng đăng nhập."),
                "Phai hien thong bao dang ky thanh cong"
        );

        // Khong co msg -> khong hien
        open("/login");
        turnOnLamp("#login");

        Assert.assertEquals(
                driver.findElements(By.cssSelector(".success")).size(),
                0,
                "Khong co msg=success thi khong duoc hien thong bao"
        );
    }
}
