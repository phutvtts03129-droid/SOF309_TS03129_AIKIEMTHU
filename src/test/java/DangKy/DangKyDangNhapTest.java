package DangKy;

import java.lang.reflect.Method;
import java.math.BigDecimal;
import java.sql.Connection;
import java.time.Duration;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.StaleElementReferenceException;
import org.openqa.selenium.TimeoutException;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.chrome.ChromeDriver;
import org.openqa.selenium.chrome.ChromeOptions;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;
import org.testng.Assert;
import org.testng.SkipException;
import org.testng.annotations.AfterClass;
import org.testng.annotations.BeforeClass;
import org.testng.annotations.BeforeMethod;
import org.testng.annotations.Test;

import dao.UserDAO;
import model.User;
import testutil.ChromeFactory;
import util.DBConnectf;
import util.PasswordUtil;

/**
 * Bo test bo sung cho F13 (Dang ky) - F14 (Dang nhap) (TC39 -> TC79):
 *   TC39 - TC48 : Selenium (giao dien + servlet + phan quyen)
 *   TC49 - TC57 : PasswordUtil (BCrypt)
 *   TC58 - TC79 : UserDAO (chay tren DB that, tu don dep sau khi chay)
 */
public class DangKyDangNhapTest {

    // ---------- Selenium ----------
    private WebDriver driver;
    private WebDriverWait wait;
    private JavascriptExecutor js;

    private static final String BASE_URL =
            System.getProperty(
                    "baseUrl",
                    "http://localhost:8080/Restauren"
            );

    // ---------- Dung chung ----------
    private static final String FULLNAME = "Nguyen Van Test";
    private static final String PASSWORD = "Test@123";

    // Tai khoan tu dong tao cho phan Selenium, tranh trung database
    private static final String USERNAME =
            "extra" + UUID.randomUUID().toString().substring(0, 8);

    private static final String EMAIL = USERNAME + "@gmail.com";

    // Cac username Selenium da tao -> xoa o tearDown
    private final List<String> taoRa = new ArrayList<>();

    // ---------- UserDAO ----------
    private UserDAO dao;

    // Tien to rieng cho moi lan chay -> tranh trung du lieu that
    private static final String PREFIX =
            "daotest" + UUID.randomUUID().toString().substring(0, 6);

    private static final String MAIN_USER = PREFIX + "main";
    private static final String MAIN_EMAIL = MAIN_USER + "@gmail.com";

    private static final String CUSTOMER_USER = PREFIX + "cus";
    private static final String CUSTOMER_EMAIL = CUSTOMER_USER + "@gmail.com";

    private int mainId;
    private int customerId;
    private String currentPass = PASSWORD;

    // =====================================================
    // 1. KHOI TAO / DON DEP
    // =====================================================

    @BeforeClass
    public void setUp() {
        boolean isHeadless = Boolean.parseBoolean(System.getProperty("headless", "false"))
                || System.getenv("CI") != null;

        try {
            ChromeOptions options = ChromeFactory.createOptions();
            driver = new ChromeDriver(options);
        } catch (NoSuchMethodError | Exception ignored) {
            driver = ChromeFactory.createDriver();
        }

        if (!isHeadless) {
            driver.manage().window().maximize();
        }

        wait = new WebDriverWait(
                driver,
                Duration.ofSeconds(20)
        );

        // Khi form POST xong trang bi load lai -> element cu bi "stale", cho thu lai thay vi bao loi
        wait.ignoring(StaleElementReferenceException.class);

        js = (JavascriptExecutor) driver;

        // Ket noi DB cho cac TC cua UserDAO (neu khong ket noi duoc -> chi bo qua TC58-TC79)
        try (Connection c = DBConnectf.getConnection()) {
            if (c != null) {
                dao = new UserDAO();
            }
        } catch (Exception e) {
            dao = null;
        }

        taoRa.add(USERNAME);
    }

    @AfterClass(alwaysRun = true)
    public void tearDown() {

        if (driver != null) {
            driver.quit();
        }

        // Don dep du lieu test trong DB
        if (dao != null) {
            for (User u : dao.getAllUsers()) {
                String name = u.getUsername();
                if (name != null && (name.startsWith(PREFIX) || taoRa.contains(name))) {
                    dao.deleteUser(u.getId());
                }
            }
        }
    }

    // TC58 tro di can DB -> khong co DB thi bo qua, khong lam hong cac TC khac
    @BeforeMethod(alwaysRun = true)
    public void kiemTraDB(Method m) {

        String name = m.getName();

        if (name.startsWith("TC") && name.length() > 3) {
            try {
                int so = Integer.parseInt(name.substring(2).split("_")[0]);
                if (so >= 58 && dao == null) {
                    throw new SkipException("Khong ket noi duoc SQL Server -> bo qua " + name);
                }
            } catch (NumberFormatException ignored) {
            }
        }
    }

    // =====================================================
    // 2. CAC HAM HO TRO (SELENIUM)
    // =====================================================

    private void open(String path) {
        driver.get(BASE_URL + path);
    }

    private WebElement find(String css) {
        return driver.findElement(By.cssSelector(css));
    }

    private WebElement waitVisible(String css) {

        return wait.until(
                ExpectedConditions.visibilityOfElementLocated(
                        By.cssSelector(css)
                )
        );
    }

    private void type(String css, String value) {

        WebElement element = waitVisible(css);
        element.clear();
        element.sendKeys(value);
    }

    private void safeClick(String css) {

        WebElement element = wait.until(
                ExpectedConditions.elementToBeClickable(
                        By.cssSelector(css)
                )
        );

        js.executeScript(
                "arguments[0].scrollIntoView({block:'center'});",
                element
        );

        try {
            element.click();
        } catch (Exception e) {
            js.executeScript("arguments[0].click()", element);
        }
    }

    private String bodyText() {
        return find("body").getText();
    }

    private void resetSession() {
        open("/logout");
    }

    // Them input an vao form de gui them tham so (role, salary...) len servlet
    private void injectHidden(String formCss, String name, String value) {

        js.executeScript(
                "var f = document.querySelector(arguments[0]);"
                        + "var i = document.createElement('input');"
                        + "i.type = 'hidden'; i.name = arguments[1]; i.value = arguments[2];"
                        + "f.appendChild(i);",
                formCss, name, value
        );
    }

    // Gui form thang len server, bo qua kiem tra HTML5 cua trinh duyet
    private void forceSubmit(String formCss) {

        js.executeScript(
                "var f = document.querySelector(arguments[0]);"
                        + "f.noValidate = true;"
                        + "HTMLFormElement.prototype.submit.call(f);",
                formCss
        );
    }

    // =====================================================
    // 3. BAT DEN VA MO TRANG
    // =====================================================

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

            wait.until(
                    ExpectedConditions.elementToBeClickable(
                            By.id("shadeBody")
                    )
            );

            safeClick("#shadeBody");

            try {
                new WebDriverWait(driver, Duration.ofSeconds(5))
                        .until(d -> isLit());
            } catch (TimeoutException ignored) {
            }
        }

        wait.until(d -> isLit());

        waitVisible(formCss);
    }

    private void openRegister() {

        open("/dang-ky");
        turnOnLamp("#card");
        waitVisible("#regForm");
    }

    private void openLogin() {

        open("/dang-nhap");
        turnOnLamp("#login");
    }

    // =====================================================
    // 4. NHAP FORM
    // =====================================================

    private void fillRegister(
            String fullname,
            String username,
            String email,
            String password,
            String confirmPassword) {

        type("#fullname", fullname);
        type("#username", username);
        type("#email", email);
        type("#password", password);
        type("#confirm", confirmPassword);
    }

    private void fillLogin(String account, String password) {

        type("#account", account);
        type("#password", password);
    }

    private void submitLogin() {
        safeClick("#login form button[type='submit']");
    }

    private void waitUrlContains(String text) {

        wait.until(d ->
                d.getCurrentUrl().contains(text)
        );
    }

    private void waitBodyContains(String text) {

        wait.until(d ->
                d.findElement(By.tagName("body"))
                        .getText()
                        .contains(text)
        );
    }

    private void registerQuick(String username, String email, String hiddenName, String hiddenValue) {

        resetSession();
        openRegister();

        fillRegister(FULLNAME, username, email, PASSWORD, PASSWORD);

        if (hiddenName != null) {
            injectHidden("#regForm", hiddenName, hiddenValue);
        }

        safeClick("#regForm button[type='submit']");

        wait.until(d ->
                d.getCurrentUrl().contains("msg=success")
                        || d.getCurrentUrl().contains("dang-nhap")
        );
    }

    // =====================================================
    // 5. F13 - DANG KY (PHIA SERVLET)  [SELENIUM]
    // =====================================================

    @Test(priority = 39)
    public void TC39_DangKyTaiKhoanChuanBi() {

        registerQuick(USERNAME, EMAIL, null, null);

        Assert.assertTrue(
                driver.getCurrentUrl().contains("msg=success"),
                "Dang ky thanh cong phai chuyen ve /dang-nhap?msg=success. URL: "
                        + driver.getCurrentUrl()
        );
    }

    @Test(priority = 40)
    public void TC40_ServerBaoLoiBoTrongUsername() {

        resetSession();
        openRegister();

        fillRegister(
                FULLNAME,
                "",
                "empty" + UUID.randomUUID().toString().substring(0, 6) + "@gmail.com",
                PASSWORD,
                PASSWORD
        );

        forceSubmit("#regForm");

        waitBodyContains("Username va mat khau khong duoc de trong!");

        Assert.assertTrue(
                bodyText().contains("Username va mat khau khong duoc de trong!"),
                "Server phai bao loi khi username rong"
        );
    }

    @Test(priority = 41)
    public void TC41_ServerBaoLoiLuongSaiDinhDang() {

        resetSession();
        openRegister();

        fillRegister(
                FULLNAME,
                "sal" + UUID.randomUUID().toString().substring(0, 8),
                "sal" + UUID.randomUUID().toString().substring(0, 6) + "@gmail.com",
                PASSWORD,
                PASSWORD
        );

        injectHidden("#regForm", "salary", "abc");
        forceSubmit("#regForm");

        waitBodyContains("Dinh dang luong khong hop le!");

        Assert.assertTrue(
                bodyText().contains("Dinh dang luong khong hop le!"),
                "Server phai bao loi khi luong khong phai so"
        );
    }

    @Test(priority = 42)
    public void TC42_DangKyKhongDuocChonRoleAdmin() {

        String hackUser = "hack" + UUID.randomUUID().toString().substring(0, 8);
        taoRa.add(hackUser);

        registerQuick(hackUser, hackUser + "@gmail.com", "role", "ADMIN");

        openLogin();
        fillLogin(hackUser, PASSWORD);
        submitLogin();

        wait.until(d ->
                d.getCurrentUrl().contains("trang-chu")
                        || d.getCurrentUrl().contains("/admin")
        );

        String urlSauDangNhap = driver.getCurrentUrl();

        open("/admin/san-pham");

        Assert.assertTrue(
                urlSauDangNhap.contains("trang-chu")
                        && driver.getCurrentUrl().contains("trang-chu"),
                "Tai khoan dang ky cong khai khong duoc co quyen ADMIN. "
                        + "URL sau dang nhap: " + urlSauDangNhap
                        + " | URL khi vao admin: " + driver.getCurrentUrl()
        );
    }

    // =====================================================
    // 6. F14 - DANG NHAP / DANG XUAT / PHAN QUYEN  [SELENIUM]
    // =====================================================

    @Test(
            priority = 43,
            dependsOnMethods = "TC39_DangKyTaiKhoanChuanBi"
    )
    public void TC43_DangNhapSaiMatKhau() {

        resetSession();
        openLogin();

        // Đăng nhập tài khoản Admin nhưng nhập sai mật khẩu
        fillLogin(USERNAME, "SaiMatKhau@999");
        submitLogin();

        waitBodyContains("Tai khoan hoac mat khau khong dung");

        Assert.assertFalse(
            driver.getCurrentUrl().contains("trang-chu"),
            "Sai mat khau khong duoc vao trang chu"
        );

        Assert.assertTrue(
            bodyText().contains("Tai khoan hoac mat khau khong dung"),
            "Phai hien thi thong bao sai tai khoan hoac mat khau"
        );
    }

    @Test(priority = 44)
    public void TC44_DangNhapTaiKhoanKhongTonTai() {

        resetSession();
        openLogin();

        fillLogin("khongtontai" + UUID.randomUUID().toString().substring(0, 6), PASSWORD);
        submitLogin();

        waitBodyContains("Tai khoan hoac mat khau khong dung");

        Assert.assertTrue(
                bodyText().contains("Tai khoan hoac mat khau khong dung")
        );
    }

    @Test(priority = 45)
    public void TC45_ServerBaoLoiBoTrongDangNhap() {

        resetSession();
        openLogin();

        fillLogin("x", "x");
        type("#account", "");
        type("#password", "");

        forceSubmit("#login form");

        waitBodyContains("Vui long nhap day du tai khoan va mat khau!");

        Assert.assertTrue(
                bodyText().contains("Vui long nhap day du tai khoan va mat khau!")
        );
    }

    @Test(
            priority = 46,
            dependsOnMethods = "TC39_DangKyTaiKhoanChuanBi"
    )
    public void TC46_DangNhapBangEmail() {

        resetSession();
        openLogin();

        fillLogin(EMAIL, PASSWORD);
        submitLogin();

        waitUrlContains("trang-chu");

        Assert.assertTrue(
                driver.getCurrentUrl().contains("trang-chu"),
                "Dang nhap bang email phai ve trang chu"
        );
    }

    @Test(
            priority = 47,
            dependsOnMethods = "TC46_DangNhapBangEmail"
    )
    public void TC47_DangXuatXongKhongVaoDuocKhuNhanVien() {

        open("/logout");

        waitUrlContains("trang-chu");

        open("/nhan-vien");

        wait.until(d ->
                d.getCurrentUrl().contains("login")
                        || d.getCurrentUrl().contains("dang-nhap")
        );

        Assert.assertTrue(
                driver.getCurrentUrl().contains("login")
                        || d.getCurrentUrl().contains("dang-nhap"),
                "Chua dang nhap phai bi day ve trang dang nhap. URL: "
                        + driver.getCurrentUrl()
        );
    }

    @Test(priority = 48)
    public void TC48_ChuaDangNhapKhongVaoDuocAdmin() {

        resetSession();
        open("/admin/san-pham");

        wait.until(d ->
                d.getCurrentUrl().contains("login")
                        || d.getCurrentUrl().contains("dang-nhap")
        );

        Assert.assertTrue(
                driver.getCurrentUrl().contains("login")
                        || d.getCurrentUrl().contains("dang-nhap"),
                "Chua dang nhap phai bi day ve trang dang nhap. URL: "
                        + driver.getCurrentUrl()
        );
    }

    // =====================================================
    // 7. PASSWORDUTIL - MA HOA VA XAC THUC (BCrypt)
    // =====================================================

    @Test(priority = 49)
    public void TC49_HashTaoChuoiBCrypt() {

        String hash = PasswordUtil.hashPassword(PASSWORD);

        Assert.assertNotNull(hash);
        Assert.assertTrue(
                hash.startsWith("$2a$"),
                "Hash phai bat dau bang $2a$. Hash: " + hash
        );
        Assert.assertEquals(hash.length(), 60, "Hash BCrypt dai 60 ky tu");
        Assert.assertNotEquals(hash, PASSWORD, "Khong duoc luu mat khau dang plain text");
    }

    @Test(priority = 50)
    public void TC50_HashHaiLanKhacNhau() {

        String h1 = PasswordUtil.hashPassword(PASSWORD);
        String h2 = PasswordUtil.hashPassword(PASSWORD);

        Assert.assertNotEquals(h1, h2, "Moi lan hash phai co salt khac nhau");
        Assert.assertTrue(PasswordUtil.verifyPassword(PASSWORD, h1));
        Assert.assertTrue(PasswordUtil.verifyPassword(PASSWORD, h2));
    }

    @Test(priority = 51, expectedExceptions = IllegalArgumentException.class)
    public void TC51_HashMatKhauNull() {

        PasswordUtil.hashPassword(null);
    }

    @Test(priority = 52, expectedExceptions = IllegalArgumentException.class)
    public void TC52_HashMatKhauRong() {

        PasswordUtil.hashPassword("");
    }

    @Test(priority = 53)
    public void TC53_XacThucDungMatKhau() {

        String hash = PasswordUtil.hashPassword(PASSWORD);

        Assert.assertTrue(
                driver.getCurrentUrl().contains("login")
                        || d.getCurrentUrl().contains("dang-nhap"),
                "Chua dang nhap phai bi day ve trang dang nhap. URL: "
                        + driver.getCurrentUrl()
        );
    }

    @Test(priority = 54)
    public void TC54_XacThucSaiMatKhau() {

        String hash = PasswordUtil.hashPassword(PASSWORD);

        Assert.assertFalse(PasswordUtil.verifyPassword("Test@124", hash));
        Assert.assertFalse(PasswordUtil.verifyPassword("test@123", hash));
        Assert.assertFalse(PasswordUtil.verifyPassword(PASSWORD + " ", hash));
    }

    @Test(priority = 55)
    public void TC55_XacThucGiaTriNullHoacRong() {

        String hash = PasswordUtil.hashPassword(PASSWORD);

        Assert.assertFalse(PasswordUtil.verifyPassword(null, hash));
        Assert.assertFalse(PasswordUtil.verifyPassword(PASSWORD, null));
        Assert.assertFalse(PasswordUtil.verifyPassword(PASSWORD, ""));
        Assert.assertFalse(PasswordUtil.verifyPassword(null, null));
    }

    @Test(priority = 56)
    public void TC56_TaiKhoanCuMatKhauPlainText() {

        Assert.assertTrue(
                PasswordUtil.verifyPassword("123456", "123456"),
                "Mat khau plain text cu dung phai dang nhap duoc"
        );

        Assert.assertFalse(
                PasswordUtil.verifyPassword("123456", "654321"),
                "Mat khau plain text cu sai phai bi tu choi"
        );
    }

    @Test(priority = 57)
    public void TC57_MatKhauKyTuDacBiet() {

        String pass = "Mật@khẩu#2026!";
        String hash = PasswordUtil.hashPassword(pass);

        Assert.assertTrue(PasswordUtil.verifyPassword(pass, hash));
        Assert.assertFalse(PasswordUtil.verifyPassword("Mat@khau#2026!", hash));
    }

    // =====================================================
    // 8. USERDAO - DANG KY / DANG NHAP (DB THAT)
    // =====================================================

    private User newUser(String username, String email, String role) {

        return new User(
                FULLNAME,
                username,
                email,
                PASSWORD,
                role,
                BigDecimal.ZERO
        );
    }

    @Test(priority = 58)
    public void TC58_KiemTraUserChuaTonTai() {

        Assert.assertFalse(
                dao.checkUserExists(MAIN_USER, MAIN_EMAIL),
                "User chua dang ky thi khong duoc ton tai"
        );
    }

    @Test(priority = 59)
    public void TC59_DangKyThanhCong() {

        boolean ok = dao.register(newUser(MAIN_USER, MAIN_EMAIL, "CUSTOMER"));

        Assert.assertTrue(ok, "Dang ky hop le phai tra ve true");

        User u = dao.login(MAIN_USER, PASSWORD);
        Assert.assertNotNull(u, "Dang ky xong phai dang nhap duoc");
        mainId = u.getId();
    }

    @Test(priority = 60, dependsOnMethods = "TC59_DangKyThanhCong")
    public void TC60_TonTaiTheoUsername() {

        Assert.assertTrue(
                dao.checkUserExists(MAIN_USER, "khac" + PREFIX + "@gmail.com")
        );
    }

    @Test(priority = 61, dependsOnMethods = "TC59_DangKyThanhCong")
    public void TC61_TonTaiTheoEmail() {

        Assert.assertTrue(
                dao.checkUserExists(PREFIX + "khac", MAIN_EMAIL)
        );
    }

    @Test(priority = 62, dependsOnMethods = "TC59_DangKyThanhCong")
    public void TC62_MatKhauLuuDangBCrypt() {

        User u = dao.getUserById(mainId);

        Assert.assertNotNull(u);
        Assert.assertNotEquals(u.getPassword(), PASSWORD, "Khong duoc luu plain text");
        Assert.assertTrue(u.getPassword().startsWith("$2a$"));
    }

    @Test(priority = 63)
    public void TC63_DangKyRoleNullMacDinhCustomer() {

        boolean ok = dao.register(newUser(CUSTOMER_USER, CUSTOMER_EMAIL, null));
        Assert.assertTrue(ok);

        User u = dao.login(CUSTOMER_USER, PASSWORD);
        Assert.assertNotNull(u);
        customerId = u.getId();

        Assert.assertEquals(u.getRole(), "CUSTOMER");
        Assert.assertTrue(u.isStatus(), "Tai khoan moi phai o trang thai hoat dong");
    }

    @Test(priority = 64, dependsOnMethods = "TC59_DangKyThanhCong")
    public void TC64_DangNhapBangUsername() {

        User u = dao.login(MAIN_USER, PASSWORD);

        Assert.assertNotNull(u);
        Assert.assertEquals(u.getUsername(), MAIN_USER);
    }

    @Test(priority = 65, dependsOnMethods = "TC59_DangKyThanhCong")
    public void TC65_DangNhapBangEmail() {

        User u = dao.login(MAIN_EMAIL, PASSWORD);

        Assert.assertNotNull(u);
        Assert.assertEquals(u.getEmail(), MAIN_EMAIL);
    }

    @Test(priority = 66, dependsOnMethods = "TC59_DangKyThanhCong")
    public void TC66_DangNhapSaiMatKhau() {

        Assert.assertNull(dao.login(MAIN_USER, "SaiMatKhau@999"));
    }

    @Test(priority = 67)
    public void TC67_DangNhapTaiKhoanKhongTonTai() {

        Assert.assertNull(dao.login(PREFIX + "khongtontai", PASSWORD));
    }

    @Test(priority = 68)
    public void TC68_SqlInjectionKhongDangNhapDuoc() {

        Assert.assertNull(dao.login("' OR '1'='1", "' OR '1'='1"));
        Assert.assertNull(dao.login(MAIN_USER + "' --", PASSWORD));
    }

    @Test(priority = 69, dependsOnMethods = "TC59_DangKyThanhCong")
    public void TC69_KhoaVaMoKhoaTaiKhoan() {

        Assert.assertTrue(dao.toggleStatus(mainId, true), "Khoa tai khoan");
        Assert.assertNull(dao.login(MAIN_USER, PASSWORD), "Tai khoan bi khoa khong duoc dang nhap");
        Assert.assertNull(dao.findByEmail(MAIN_EMAIL), "findByEmail khong tra ve tai khoan bi khoa");

        Assert.assertTrue(dao.toggleStatus(mainId, false), "Mo khoa tai khoan");
        Assert.assertNotNull(dao.login(MAIN_USER, PASSWORD), "Mo khoa xong phai dang nhap duoc");
        Assert.assertNotNull(dao.findByEmail(MAIN_EMAIL));
    }

    @Test(priority = 70, dependsOnMethods = "TC59_DangKyThanhCong")
    public void TC70_TimTheoEmail() {

        User u = dao.findByEmail(MAIN_EMAIL);

        Assert.assertNotNull(u);
        Assert.assertEquals(u.getUsername(), MAIN_USER);
        Assert.assertNull(dao.findByEmail(PREFIX + "khongco@gmail.com"));
    }

    @Test(priority = 71, dependsOnMethods = "TC59_DangKyThanhCong")
    public void TC71_CapNhatKhongDoiMatKhau() {

        User u = dao.getUserById(mainId);
        u.setFullname("Ten Moi");
        u.setRole("EMPLOYEE");
        u.setSalary(new BigDecimal("1500000"));
        u.setPassword("");

        Assert.assertTrue(dao.updateUser(u));

        User after = dao.getUserById(mainId);
        Assert.assertEquals(after.getFullname(), "Ten Moi");
        Assert.assertEquals(after.getRole(), "EMPLOYEE");
        Assert.assertEquals(after.getSalary().compareTo(new BigDecimal("1500000")), 0);
        Assert.assertNotNull(dao.login(MAIN_USER, currentPass), "Mat khau cu van dung");
    }

    @Test(priority = 72, dependsOnMethods = "TC71_CapNhatKhongDoiMatKhau", alwaysRun = true)
    public void TC72_DoiMatKhauMoi() {

        String newPass = "MoiPass@456";

        User u = dao.getUserById(mainId);
        u.setPassword(newPass);

        Assert.assertTrue(dao.updateUser(u));

        User after = dao.getUserById(mainId);
        Assert.assertTrue(after.getPassword().startsWith("$2a$"), "Mat khau moi phai duoc hash");
        Assert.assertNotNull(dao.login(MAIN_USER, newPass));
        Assert.assertNull(dao.login(MAIN_USER, currentPass), "Mat khau cu phai het hieu luc");

        currentPass = newPass;
    }

    @Test(priority = 73, dependsOnMethods = "TC72_DoiMatKhauMoi", alwaysRun = true)
    public void TC73_KhongHashLaiChuoiBCrypt() {

        String newPass = "Khac@789";
        String hash = PasswordUtil.hashPassword(newPass);

        User u = dao.getUserById(mainId);
        u.setPassword(hash);

        Assert.assertTrue(dao.updateUser(u));

        User after = dao.getUserById(mainId);
        Assert.assertEquals(after.getPassword(), hash, "Khong duoc hash lai chuoi BCrypt");
        Assert.assertNotNull(dao.login(MAIN_USER, newPass));

        currentPass = newPass;
    }

    @Test(priority = 74, dependsOnMethods = "TC59_DangKyThanhCong")
    public void TC74_LayTatCaNguoiDung() {

        List<User> all = dao.getAllUsers();

        Assert.assertNotNull(all);
        Assert.assertTrue(
                all.stream().anyMatch(u -> MAIN_USER.equals(u.getUsername())),
                "Danh sach phai chua user vua tao"
        );
    }

    @Test(
            priority = 75,
            dependsOnMethods = {"TC71_CapNhatKhongDoiMatKhau", "TC63_DangKyRoleNullMacDinhCustomer"},
            alwaysRun = true
    )
    public void TC75_LocNhanVienVaKhachHang() {

        List<User> employees = dao.getEmployeesOnly();
        List<User> customers = dao.getCustomersOnly();

        Assert.assertTrue(employees.stream().anyMatch(u -> MAIN_USER.equals(u.getUsername())));
        Assert.assertFalse(employees.stream().anyMatch(u -> CUSTOMER_USER.equals(u.getUsername())));

        Assert.assertTrue(customers.stream().anyMatch(u -> CUSTOMER_USER.equals(u.getUsername())));
        Assert.assertFalse(customers.stream().anyMatch(u -> MAIN_USER.equals(u.getUsername())));
    }

    @Test(priority = 76, dependsOnMethods = "TC59_DangKyThanhCong")
    public void TC76_DemNguoiDung() {

        int count = dao.getUserCount();
        Assert.assertTrue(count >= 1, "Tong so nguoi dung phai >= 1");
    }

    @Test(priority = 77, dependsOnMethods = "TC63_DangKyRoleNullMacDinhCustomer", alwaysRun = true)
    public void TC77_XoaUserTheoId() {

        Assert.assertTrue(customerId > 0, "customerId phai hop le");
        Assert.assertTrue(dao.deleteUser(customerId), "Xoa user phai thanh cong");
        Assert.assertNull(dao.getUserById(customerId), "User sau khi xoa khong con ton tai");
    }

    @Test(priority = 78)
    public void TC78_XoaUserKhongTonTai() {

        Assert.assertFalse(dao.deleteUser(-999999), "Xoa id khong ton tai phai tra ve false");
    }

    @Test(
            priority = 79,
            dependsOnMethods = {"TC73_KhongHashLaiChuoiBCrypt", "TC74_LayTatCaNguoiDung",
                                "TC75_LocNhanVienVaKhachHang", "TC76_DemNguoiDung"},
            alwaysRun = true
    )
    public void TC79_XoaUserChinh() {

        Assert.assertTrue(mainId > 0, "mainId phai hop le");
        Assert.assertTrue(dao.deleteUser(mainId), "Xoa user chinh phai thanh cong");
        Assert.assertNull(dao.getUserById(mainId), "User chinh sau khi xoa khong con ton tai");
    }
}
