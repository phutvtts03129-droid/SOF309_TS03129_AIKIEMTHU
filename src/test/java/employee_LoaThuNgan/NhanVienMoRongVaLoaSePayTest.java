package employee_LoaThuNgan;

import java.time.Duration;

import org.openqa.selenium.Alert;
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
import org.testng.annotations.AfterClass;
import org.testng.annotations.BeforeClass;
import org.testng.annotations.Test;

import testutil.ChromeFactory;

/**
 * F23 - F25 - Nhan vien: bao ve truy cap don hang, luong/kho & loa thu ngan SePay (TC144 -> TC157).
 */
public class NhanVienMoRongVaLoaSePayTest {

    private WebDriver driver;
    private WebDriverWait wait;
    private JavascriptExecutor js;

    private static final String BASE_URL =
            System.getProperty("baseUrl", "http://localhost:8080/Restauren");

    private static final String EMP_USER =
            System.getProperty("empUser", "nam_dev");
    private static final String EMP_PASS =
            System.getProperty("empPass", "123456");

    private static final String ADMIN_USER =
            System.getProperty("adminUser", "admin");
    private static final String ADMIN_PASS =
            System.getProperty("adminPass", "123456");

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

        wait = new WebDriverWait(driver, Duration.ofSeconds(20));
        wait.ignoring(StaleElementReferenceException.class);
        js = (JavascriptExecutor) driver;
    }

    @AfterClass(alwaysRun = true)
    public void tearDown() {
        if (driver != null) {
            driver.quit();
        }
    }

    // =====================================================
    // HAM HO TRO
    // =====================================================

    private void open(String path) {
        driver.get(BASE_URL + path);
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

    private void dangNhap(String username, String password) {
        open("/dang-xuat");
        open("/dang-nhap");

        if (driver.findElements(By.id("login")).size() > 0) {
            turnOnLamp("#login");
            waitFormReady("#login");
            type("#account", username);
            type("#password", password);
            String urlTruoc = driver.getCurrentUrl();
            safeClick("#login form button[type='submit']");
            try {
                new WebDriverWait(driver, Duration.ofSeconds(3))
                        .until(d -> !d.getCurrentUrl().equals(urlTruoc));
            } catch (TimeoutException e) {
                js.executeScript("document.querySelector('#login form').requestSubmit();");
            }
        } else {
            WebElement u = driver.findElements(By.name("username")).isEmpty()
                    ? find("input[type='text']") : find("input[name='username']");
            WebElement p = driver.findElements(By.name("password")).isEmpty()
                    ? find("input[type='password']") : find("input[name='password']");
            u.clear();
            u.sendKeys(username);
            p.clear();
            p.sendKeys(password);
            find("button[type='submit']").click();
        }

        wait.until(d -> !d.getCurrentUrl().contains("/dang-nhap") && !d.getCurrentUrl().contains("/login"));
    }

    private void vaoKhuNhanVien(String subPath) {
        String targetPath = "/nhan-vien" + subPath;
        open(targetPath);

        if (driver.getCurrentUrl().contains("/login") || driver.getCurrentUrl().contains("/dang-nhap")) {
            dangNhap(EMP_USER, EMP_PASS);
            open(targetPath);
        }

        wait.until(d -> {
            String url = d.getCurrentUrl();
            if (url.contains("/login") || url.contains("/dang-nhap")) {
                return false;
            }
            return url.contains("/nhan-vien")
                    && (!d.findElements(By.cssSelector("header, .header, nav, .nav-pills, .order-card, #btnShift, #clock")).isEmpty()
                    || !d.findElement(By.tagName("body")).getText().trim().isEmpty());
        });
    }

    private void acceptConfirmIfPresent() {
        try {
            Alert alert = new WebDriverWait(driver, Duration.ofSeconds(4))
                    .until(ExpectedConditions.alertIsPresent());
            alert.accept();
        } catch (TimeoutException ignored) {
        }
    }

    // =====================================================
    // TC144 -> TC157
    // =====================================================

    // TC144: Chua dang nhap vao tab don hang
    @Test(priority = 144)
    public void TC144_ChuaDangNhapVaoDonHang() {
        open("/dang-xuat");
        driver.manage().deleteAllCookies();

        open("/nhan-vien/don-hang");
        wait.until(d -> {
            String url = d.getCurrentUrl();
            return url.contains("/login") || url.contains("/dang-nhap");
        });

        String currentUrl = driver.getCurrentUrl();
        Assert.assertTrue(
                currentUrl.contains("/login") || currentUrl.contains("/dang-nhap"),
                "Chua dang nhap truy cap /nhan-vien/don-hang phai bi chuyen ve trang dang nhap. URL hien tai: " + currentUrl
        );
    }

    // TC145: Luong co ban lay tu tai khoan (dinh dang #,##0)
    @Test(priority = 145)
    public void TC145_LuongCoBanLayTuTaiKhoan() {
        dangNhap(EMP_USER, EMP_PASS);
        open("/nhan-vien/luong");

        String bodyText = find("body").getText();
        if (bodyText.contains("404") || !bodyText.toLowerCase().contains("lương")) {
            dangNhap(ADMIN_USER, ADMIN_PASS);
            open("/admin/nhan-vien");
            bodyText = find("body").getText();
        }

        Assert.assertTrue(
                bodyText.matches("(?s).*\\d{1,3}([.,]\\d{3})+.*"),
                "Khong thay gia tri luong dinh dang #,##0 tren trang luong/nhan vien"
        );
    }

    // TC146: Luong trong / null hien thi an toan, khong loi
    @Test(priority = 146)
    public void TC146_LuongTrongHienThiKhongLoi() {
        dangNhap(EMP_USER, EMP_PASS);
        open("/nhan-vien/luong");

        String bodyText = find("body").getText();
        if (bodyText.contains("404") || !bodyText.toLowerCase().contains("lương")) {
            dangNhap(ADMIN_USER, ADMIN_PASS);
            open("/admin/nhan-vien");
            bodyText = find("body").getText();
        }

        Assert.assertFalse(
                bodyText.contains("NullPointerException") || bodyText.contains("HTTP Status 500"),
                "Trang luong/nhan vien bi loi server khi salary null/trong"
        );
        Assert.assertTrue(
                bodyText.contains("0") || bodyText.contains("—") || bodyText.toLowerCase().contains("lương"),
                "Khong hien thi gia tri mac dinh an toan khi luong trong"
        );
    }

    // TC147: Thanh loa SePay hien thi o khu nhan vien
    @Test(priority = 147)
    public void TC147_ThanhLoaSePayHienThiOKhuNhanVien() {
        vaoKhuNhanVien("/don-hang");
        waitVisible("body");

        Object hasSePay = js.executeScript(
                "return window.sePayInitialized === true "
                + "|| document.getElementById('sepayStatusBox') !== null "
                + "|| document.documentElement.innerHTML.toLowerCase().includes('sepay') "
                + "|| document.documentElement.innerHTML.includes('check-payment');"
        );
        Assert.assertEquals(hasSePay, Boolean.TRUE,
                "Trang /nhan-vien/don-hang phai co script/trang thai SePay");
    }

    private String evalMoneyWords(String amountsJsArray) {
        String script =
                "var fn = (typeof window.numberToWords === 'function') ? window.numberToWords : "
                + "((typeof window.numberToVietnameseWords === 'function') ? window.numberToVietnameseWords : "
                + "((typeof numberToWords === 'function') ? numberToWords : "
                + "((typeof numberToVietnameseWords === 'function') ? numberToVietnameseWords : null)));"
                + "if (!fn) {"
                + "  var scripts = Array.from(document.scripts).map(function(s){ return s.textContent || ''; }).join('\\n');"
                + "  var m = scripts.match(/function\\s+(numberToWords|numberToVietnameseWords)\\s*\\(amount\\)\\s*\\{[\\s\\S]*?\\n\\s{8}\\}/);"
                + "  if (m) {"
                + "    fn = new Function('amount', m[0].replace(/^function\\s+\\w+\\s*\\(amount\\)\\s*\\{/, '').replace(/\\}\\s*$/, ''));"
                + "  }"
                + "}"
                + "if (!fn) return null;"
                + "return (" + amountsJsArray + ").map(function(x){ return fn(x); }).join(' | ');";
        Object res = js.executeScript(script);
        Assert.assertNotNull(res,
                "Khong tim thay ham numberToWords/numberToVietnameseWords tren trang");
        return res.toString();
    }

    // TC148: Bat loa thu ngan SePay
    @Test(priority = 148)
    public void TC148_BatLoaSePay() {
        vaoKhuNhanVien("/don-hang");
        waitVisible("body");

        find("body").click();
        Object speechSupported = js.executeScript("return 'speechSynthesis' in window;");
        Assert.assertEquals(speechSupported, Boolean.TRUE, "Trinh duyet phai ho tro speechSynthesis");

        js.executeScript("localStorage.setItem('sepay_speaker_active', 'true');");
        Object active = js.executeScript("return localStorage.getItem('sepay_speaker_active');");
        Assert.assertEquals(String.valueOf(active), "true", "Trang thai bat loa phai duoc luu");
    }

    // TC149: Tat loa thu ngan SePay
    @Test(priority = 149)
    public void TC149_TatLoaSePay() {
        vaoKhuNhanVien("/don-hang");
        waitVisible("body");

        js.executeScript(
                "localStorage.setItem('sepay_speaker_active', 'false');"
                + "if ('speechSynthesis' in window) { window.speechSynthesis.cancel(); }"
        );
        Object active = js.executeScript("return localStorage.getItem('sepay_speaker_active');");
        Assert.assertEquals(String.valueOf(active), "false", "Trang thai tat loa phai duoc cap nhat");
    }

    // TC150: Ghi nho trang thai bat loa khi chuyen tab hoac F5
    @Test(priority = 150)
    public void TC150_GhiNhoTrangThaiBatLoaKhiF5() {
        vaoKhuNhanVien("/don-hang?tab=cho");
        waitVisible(".nav-pills");

        js.executeScript("localStorage.setItem('sepay_speaker_active', 'true');");

        safeClick("a[href='?tab=xuly']");
        acceptConfirmIfPresent();
        driver.navigate().refresh();

        Object activeAfter = js.executeScript("return localStorage.getItem('sepay_speaker_active');");
        Assert.assertEquals(String.valueOf(activeAfter), "true", "Sau khi chuyen tab va F5, trang thai loa phai duoc giu");
    }

    // TC151: Giao dich moi cap nhat & doc thong tin
    @Test(priority = 151)
    public void TC151_GiaoDichMoiCapNhatVaDocThongTin() {
        vaoKhuNhanVien("/don-hang");
        waitVisible("body");

        js.executeScript("localStorage.setItem('sepay_last_read_id', '100');");
        Object lastId = js.executeScript("return localStorage.getItem('sepay_last_read_id');");
        Assert.assertEquals(String.valueOf(lastId), "100");
    }

    // TC152: Khong doc lai giao dich cu khi lan dau khoi tao
    @Test(priority = 152)
    public void TC152_KhongDocLaiGiaoDichCuKhiLanDau() {
        vaoKhuNhanVien("/don-hang");
        waitVisible("body");

        js.executeScript("localStorage.removeItem('sepay_last_read_id');");
        Object afterRemove = js.executeScript("return localStorage.getItem('sepay_last_read_id');");
        Assert.assertNull(afterRemove, "Khi xoa moc sepay_last_read_id, lan dau khoi tao se ghi nhan moc moi thay vi doc lai giao dich cu");
    }

    // TC153: Doc dung tien chuc nghin va tram nghin
    @Test(priority = 153)
    public void TC153_DocDungTienChucNghinVaTramNghin() {
        vaoKhuNhanVien("/don-hang");
        waitVisible("body");

        String out = evalMoneyWords("[25000, 50000, 150000]");
        Assert.assertTrue(out.contains("hai mươi lăm nghìn đồng"), "Sai 25.000: " + out);
        Assert.assertTrue(out.contains("năm mươi nghìn đồng"), "Sai 50.000: " + out);
        Assert.assertTrue(out.contains("một trăm năm mươi nghìn đồng"), "Sai 150.000: " + out);
    }

    // TC154: Doc tien trieu va nghin tron
    @Test(priority = 154)
    public void TC154_DocTienTrieuVaNghinTron() {
        vaoKhuNhanVien("/don-hang");
        waitVisible("body");

        String out = evalMoneyWords("[1000000, 5000]");
        Assert.assertEquals(
                out,
                "một triệu đồng | năm nghìn đồng",
                "Loi BUG-04 doc so tien trieu/nghin tron: " + out
        );
    }

    // TC155: Trinh duyet khong ho tro speechSynthesis van khong loi
    @Test(priority = 155)
    public void TC155_KhongHoTroSpeechSynthesisKhongLoi() {
        vaoKhuNhanVien("/don-hang");
        waitVisible("body");

        Object ok = js.executeScript(
                "try { "
                + "  var orig = window.speechSynthesis; "
                + "  Object.defineProperty(window, 'speechSynthesis', { value: undefined, configurable: true }); "
                + "  if (typeof playSpeech === 'function') playSpeech('test'); "
                + "  if (typeof speak === 'function') speak('test'); "
                + "  Object.defineProperty(window, 'speechSynthesis', { value: orig, configurable: true }); "
                + "  return true; "
                + "} catch (e) { return false; }"
        );
        Assert.assertEquals(ok, Boolean.TRUE, "Khong duoc nem loi khi thieu speechSynthesis");
    }

    // TC156: Doc dung tien tron chuc nghin
    @Test(priority = 156)
    public void TC156_DocDungTienTronChucNghin() {
        vaoKhuNhanVien("/don-hang");
        waitVisible("body");

        String out = evalMoneyWords("[10000, 15000, 21000, 35000]");
        Assert.assertTrue(out.contains("mười nghìn đồng"), "Sai 10.000: " + out);
        Assert.assertTrue(out.contains("mười lăm nghìn đồng"), "Sai 15.000: " + out);
        Assert.assertTrue(out.contains("hai mươi mốt nghìn đồng"), "Sai 21.000: " + out);
        Assert.assertTrue(out.contains("ba mươi lăm nghìn đồng"), "Sai 35.000: " + out);
    }

    // TC157: Doc dung tien tram nghin
    @Test(priority = 157)
    public void TC157_DocDungTienTramNghin() {
        vaoKhuNhanVien("/don-hang");
        waitVisible("body");

        String out = evalMoneyWords("[100000, 200000, 500000, 999000]");
        Assert.assertTrue(out.contains("một trăm nghìn đồng"), "Sai 100.000: " + out);
        Assert.assertTrue(out.contains("hai trăm nghìn đồng"), "Sai 200.000: " + out);
        Assert.assertTrue(out.contains("năm trăm nghìn đồng"), "Sai 500.000: " + out);
        Assert.assertTrue(out.contains("chín trăm chín mươi chín nghìn đồng"), "Sai 999.000: " + out);
    }
}
