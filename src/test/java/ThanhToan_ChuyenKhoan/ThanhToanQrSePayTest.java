package ThanhToan;

import java.time.Duration;
import java.util.List;

import org.openqa.selenium.By;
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

import dao.UserDAO;
import model.User;
import testutil.ChromeFactory;

/**
 * F16 - Thanh toan: thong tin nguoi nhan (TC158 -> TC166).
 * Ten ham = ma TC trong bang test case de de doi chieu.
 *
 * Du lieu can co trong DB:
 *   - Tai khoan thanhtu99 / 123456 (CUSTOMER)
 *   - San pham id = 1 (Ca Chua Cherry) con hang
 *
 * Mac dinh TC165 KHONG tao don that (chan lenh gui form sau khi kiem tra
 * validation cua trang). Muon tao don that: -DtaoDonThat=true
 */
public class ThanhToanTest {

    private WebDriver driver;
    private WebDriverWait wait;
    private JavascriptExecutor js;

    private static final String BASE_URL =
            System.getProperty(
                    "baseUrl",
                    "http://localhost:8080/Restauren"
            );

    private static final boolean TAO_DON_THAT = Boolean.getBoolean("taoDonThat");

    private static final String TAI_KHOAN = "thanhtu99";
    private static final String MAT_KHAU = "123456";
    private static final String TEN_SP = "Cà Chua Cherry";
    private static final String TRANG_THANH_TOAN = "/thanh-toan?id=1&soLuong=1";

    // =====================================================
    // 1. KHOI TAO CHROME + DANG NHAP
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

        wait.ignoring(StaleElementReferenceException.class);

        js = (JavascriptExecutor) driver;

        System.out.println("===== BAT DAU TEST F16 - THANH TOAN =====");

        // Phai dang nhap truoc khi thanh toan
        dangNhapKhachHang();
    }

    @AfterClass(alwaysRun = true)
    public void tearDown() {

        if (driver != null) {
            driver.quit();
        }

        System.out.println("===== KET THUC TEST F16 - THANH TOAN =====");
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

    private boolean isValid(String css) {

        return (Boolean) js.executeScript(
                "return arguments[0].checkValidity()",
                find(css)
        );
    }

    private String valueOf(String css) {
        return find(css).getAttribute("value");
    }

    // Cho toast hien dung noi dung
    private void waitToast(String text) {

        wait.until(d ->
                d.findElement(By.id("toast"))
                        .getAttribute("textContent")
                        .contains(text)
        );
    }

    // =====================================================
    // 3. DANG NHAP (BAT DEN)
    // =====================================================

    private boolean isLit() {

        String cls = driver.findElement(By.tagName("body")).getAttribute("class");
        return cls != null && cls.contains("lit");
    }

    private void turnOnLamp(String formCss) {

        // login.jsp nho trang thai den trong sessionStorage -> den sang roi thi KHONG bam nua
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

    // Cho hieu ung hien form chay xong de bam nut khong bi lech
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
    // 4. TRANG THANH TOAN
    // =====================================================

    private void moTrangThanhToan() {

        open(TRANG_THANH_TOAN);
        waitVisible("#tenNhan");
    }

    // Bam nut "Dat hang ngay" (ban desktop nam trong khung tom tat don hang)
    private void bamDatHang() {
        safeClick("#btnOrder");
    }

    // Chon vi tri giao hang bang cach bam len ban do (lech khoi ghim cua hang o giua)
    private void chonViTriTrenBanDo() {

        WebElement map = waitVisible("#map");

        js.executeScript("arguments[0].scrollIntoView({block:'center'});", map);

        new Actions(driver)
                .moveToElement(map, 120, 80)
                .click()
                .perform();

        wait.until(d -> !valueOf("#viDo").isEmpty());
    }

    // =====================================================
    // 5. F16 - THANH TOAN: THONG TIN NGUOI NHAN
    // =====================================================

    // TC158 - Hien thi trang thanh toan
    @Test(priority = 158)
    public void TC158_HienThiTrangThanhToan() {

        moTrangThanhToan();

        // Thanh 3 buoc
        List<WebElement> steps = driver.findElements(By.cssSelector(".steps .s"));

        Assert.assertEquals(steps.size(), 3, "Phai co 3 buoc");

        Assert.assertTrue(steps.get(0).getText().contains("Chọn sản phẩm"));
        Assert.assertTrue(steps.get(1).getText().contains("Thanh toán"));
        Assert.assertTrue(steps.get(2).getText().contains("Hoàn tất"));

        Assert.assertTrue(
                steps.get(0).getAttribute("class").contains("done"),
                "Buoc 1 'Chon san pham' phai co dau tick (done)"
        );

        Assert.assertTrue(
                steps.get(1).getAttribute("class").contains("now"),
                "Buoc 2 'Thanh toan' la buoc hien tai"
        );

        // Thong tin san pham (khop voi san pham id=1 trong DB)
        String tenSp = find(".item h6").getText().trim();

        Assert.assertTrue(
                tenSp.toLowerCase().contains("súp lơ xanh hữu cơ"),
                "Ten san pham sai. Hien thi: " + tenSp
        );

        String donGia = find(".item small").getText();

        Assert.assertTrue(donGia.contains("Đơn giá") && donGia.contains("₫"),
                "Phai co don gia. Hien thi: " + donGia);

        Assert.assertEquals(find("#qVal").getText().trim(), "1", "So luong phai la 1");

        String tong = find("#sumTotal").getText();

        Assert.assertTrue(tong.matches(".*\\d.*₫.*"), "Tong tien phai co so va ky hieu ₫. Hien thi: " + tong);
        Assert.assertEquals(tong, find("#sumSub").getText(), "Tong = tam tinh (mien phi van chuyen)");
    }

    // TC159 - Tu dien ho ten khi da dang nhap
    @Test(priority = 159)
    public void TC159_TuDienHoTenKhiDaDangNhap() {

        User u = new UserDAO().login(TAI_KHOAN, MAT_KHAU);

        Assert.assertNotNull(u, "Phai co tai khoan " + TAI_KHOAN + " trong DB");

        String kyVong = u.getFullname() == null ? "" : u.getFullname();

        moTrangThanhToan();

        Assert.assertEquals(
                valueOf("#tenNhan"),
                kyVong,
                "O Ho va ten phai duoc dien san tu tai khoan dang nhap"
        );
    }

    // TC160 - Bo trong ho ten
    @Test(priority = 160)
    public void TC160_BoTrongHoTen() {

        moTrangThanhToan();

        type("#tenNhan", "");
        type("#sdt", "0912345678");

        bamDatHang();

        waitToast("Vui lòng nhập họ tên");

        wait.until(d ->
                "tenNhan".equals(d.switchTo().activeElement().getAttribute("id"))
        );

        Assert.assertTrue(
                driver.getCurrentUrl().contains("id=1"),
                "Form khong duoc gui di. URL: " + driver.getCurrentUrl()
        );
    }

    // TC161 - So dien thoai thieu so
    @Test(priority = 161)
    public void TC161_SoDienThoaiThieuSo() {

        moTrangThanhToan();

        type("#tenNhan", "Nguyen Van A");
        type("#sdt", "091234567");

        bamDatHang();

        waitToast("Số điện thoại phải gồm 10 chữ số");

        Assert.assertTrue(
                driver.getCurrentUrl().contains("id=1"),
                "Form khong duoc gui di. URL: " + driver.getCurrentUrl()
        );
    }

    // TC162 - So dien thoai co chu
    @Test(priority = 162)
    public void TC162_SoDienThoaiCoChu() {

        moTrangThanhToan();

        type("#tenNhan", "Nguyen Van A");
        type("#sdt", "09123abc45");

        bamDatHang();

        waitToast("Số điện thoại phải gồm 10 chữ số");

        Assert.assertTrue(
                driver.getCurrentUrl().contains("id=1"),
                "Form khong duoc gui di. URL: " + driver.getCurrentUrl()
        );
    }

    // TC163 - So dien thoai hop le, toi da 10 ky tu
    @Test(priority = 163)
    public void TC163_SoDienThoaiHopLe() {

        moTrangThanhToan();

        type("#sdt", "0912345678");

        Assert.assertEquals(valueOf("#sdt"), "0912345678");
        Assert.assertTrue(isValid("#sdt"), "SDT 10 chu so phai hop le");

        // Go nhieu hon 10 ky tu -> chi nhan 10
        type("#sdt", "09123456789012");

        Assert.assertEquals(
                valueOf("#sdt"),
                "0912345678",
                "O SDT chi cho nhap toi da 10 ky tu"
        );

        Assert.assertEquals(find("#sdt").getAttribute("maxlength"), "10");
    }

    // TC164 - Gioi han do dai ho ten
    @Test(priority = 164)
    public void TC164_GioiHanDoDaiHoTen() {

        moTrangThanhToan();

        String chuoi100 = "A".repeat(100);

        type("#tenNhan", chuoi100);

        Assert.assertEquals(find("#tenNhan").getAttribute("maxlength"), "80");

        Assert.assertEquals(
                valueOf("#tenNhan").length(),
                80,
                "O ho ten chi nhan toi da 80 ky tu"
        );
    }

    // TC165 - Ghi chu don hang la tuy chon
    @Test(priority = 165)
    public void TC165_GhiChuLaTuyChon() {

        moTrangThanhToan();

        type("#tenNhan", "Nguyen Van A");
        type("#sdt", "0912345678");
        type("#diaChi", "123 Nguyen Hue, Quan 1, TP.HCM");
        type("#ghiChu", "");

        chonViTriTrenBanDo();

        // Dia chi co the bi ban do tu dien lai (reverse geocode) -> dien lai cho chac
        type("#diaChi", "123 Nguyen Hue, Quan 1, TP.HCM");

        Assert.assertEquals(valueOf("#ghiChu"), "", "Ghi chu de trong");

        if (TAO_DON_THAT) {

            // Gui don that: phai sang trang "Dat hang thanh cong"
            bamDatHang();

            waitVisible(".ok-card");

            Assert.assertTrue(
                    find(".ok-card").getText().contains("Đặt hàng thành công"),
                    "De trong ghi chu van dat hang duoc"
            );

        } else {

            // Khong tao don that: ghi lai viec trang co chan form hay khong, roi huy gui
            js.executeScript(
                    "window.__chan = null;"
                            + "document.getElementById('formThanhToan').addEventListener('submit', function(e){"
                            + "  window.__chan = e.defaultPrevented;"
                            + "  e.preventDefault();"
                            + "});"
            );

            bamDatHang();

            wait.until(d ->
                    js.executeScript("return window.__chan;") != null
            );

            Assert.assertEquals(
                    js.executeScript("return window.__chan;"),
                    Boolean.FALSE,
                    "Thieu ghi chu khong duoc lam trang chan viec gui form"
            );
        }
    }

    // TC166 - Khach chua dang nhap
    // LUU Y: ThanhToanServlet.doGet bat buoc dang nhap -> khach se bi chuyen ve trang dang nhap,
    // nen khong the thay o "Ho va ten" de trong nhu mo ta trong bang test case.
    @Test(priority = 166)
    public void TC166_KhachChuaDangNhap() {

        open("/logout");
        open("/thanh-toan?id=1");

        wait.until(d -> d.getCurrentUrl().contains("dang-nhap"));

        Assert.assertTrue(
                driver.getCurrentUrl().contains("dang-nhap"),
                "Khach chua dang nhap phai bi chuyen ve trang dang nhap. URL: " + driver.getCurrentUrl()
        );

        Assert.assertEquals(
                driver.findElements(By.id("tenNhan")).size(),
                0,
                "Khach chua dang nhap khong duoc thay form thanh toan"
        );
    }
}
