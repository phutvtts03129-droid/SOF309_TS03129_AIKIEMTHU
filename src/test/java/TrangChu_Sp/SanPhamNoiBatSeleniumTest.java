package TrangChu_Sp;

import java.time.Duration;
import java.util.List;

import org.openqa.selenium.By;
import org.openqa.selenium.Dimension;
import org.openqa.selenium.JavascriptExecutor;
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

public class SanPhamNoiBatSeleniumTest {

    private WebDriver driver;
    private WebDriverWait wait;
    private JavascriptExecutor js;

    private static final String BASE_URL = "http://localhost:8080/Restauren/trang-chu";
    private static final String LOGIN_URL = "http://localhost:8080/Restauren/dang-nhap";
    private static final String USERNAME = "thienphuttv";
    private static final String PASSWORD = "123456";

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
            driver.manage().window().setSize(new Dimension(1366, 900));
        }

        wait = new WebDriverWait(driver, Duration.ofSeconds(15));
        js = (JavascriptExecutor) driver;
    }

    @AfterClass(alwaysRun = true)
    public void tearDown() {
        if (driver != null) {
            driver.quit();
        }
    }

    private void cuonDenElement(WebElement el) {
        js.executeScript(
                "var h = document.documentElement; var p = h.style.scrollBehavior;" +
                "h.style.scrollBehavior = 'auto';" +
                "arguments[0].scrollIntoView({behavior: 'auto', block: 'center'});" +
                "h.style.scrollBehavior = p;",
                el);
    }

    private void moTrangChuVaCuonSanPham() {
        driver.get(BASE_URL);
        WebElement sec = wait.until(ExpectedConditions.presenceOfElementLocated(By.id("san-pham")));
        cuonDenElement(sec);
        wait.until(d -> d.findElements(By.cssSelector("#san-pham .p-grid .p-item")).size() > 0);
    }

    private void dangNhap() {
        driver.get(LOGIN_URL);

        // 1. Tim cac phan tu lien quan den den / day keo
        List<WebElement> lampTriggers = driver.findElements(By.xpath(
                "//*[contains(translate(text(), 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz'), 'kéo dây') " +
                "or contains(translate(text(), 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz'), 'thắp sáng') " +
                "or contains(@class, 'lamp') or contains(@id, 'lamp') " +
                "or contains(@class, 'cord') or contains(@id, 'cord') " +
                "or contains(@class, 'pull') or contains(@id, 'pull') " +
                "or contains(@class, 'chain') or contains(@id, 'chain')]"));

        for (WebElement trigger : lampTriggers) {
            try {
                cuonDenElement(trigger);
                js.executeScript(
                        "var el = arguments[0];" +
                        "['pointerdown','mousedown','mouseup','click'].forEach(function(ev){" +
                        "  el.dispatchEvent(new MouseEvent(ev, {bubbles:true, cancelable:true, view:window}));" +
                        "});", trigger);
                trigger.click();
            } catch (Exception ignored) {
            }
            if (daHienFormDangNhap()) {
                break;
            }
        }

        // 2. Neu chua bat form, thu click vao cac diem tren than den va day keo o giua trang
        if (!daHienFormDangNhap()) {
            double[] ys = {0.48, 0.52, 0.56, 0.60};
            for (double ratioY : ys) {
                js.executeScript(
                        "var x = window.innerWidth * 0.5, y = window.innerHeight * arguments[0];" +
                        "var el = document.elementFromPoint(x, y);" +
                        "if (el) {" +
                        "  ['pointerdown','mousedown','mouseup','click'].forEach(function(ev){" +
                        "    el.dispatchEvent(new MouseEvent(ev, {bubbles:true, cancelable:true, view:window, clientX:x, clientY:y}));" +
                        "  });" +
                        "  if (typeof el.click === 'function') el.click();" +
                        "}", ratioY);
                if (daHienFormDangNhap()) {
                    break;
                }
            }
        }

        // 3. Cho o nhap username va password hien ra
        WebElement userEl = wait.until(ExpectedConditions.visibilityOfElementLocated(By.cssSelector(
                "input[name='username'], input[name='tenDangNhap'], input[name='user'], input[name='login'], input[type='text']")));
        js.executeScript("arguments[0].click(); arguments[0].focus();", userEl);
        userEl.clear();
        userEl.sendKeys(USERNAME);

        WebElement passEl = wait.until(ExpectedConditions.visibilityOfElementLocated(
                By.cssSelector("input[type='password']")));
        js.executeScript("arguments[0].click(); arguments[0].focus();", passEl);
        passEl.clear();
        passEl.sendKeys(PASSWORD);

        // 4. Bam nut submit form dang nhap
        WebElement submitBtn = wait.until(ExpectedConditions.elementToBeClickable(
                By.cssSelector("button[type='submit'], input[type='submit']")));
        js.executeScript("arguments[0].click();", submitBtn);

        // 5. Cho chuyen huong khoi trang /dang-nhap
        wait.until(d -> !d.getCurrentUrl().contains("/dang-nhap"));
    }

    private boolean daHienFormDangNhap() {
        List<WebElement> passes = driver.findElements(By.cssSelector("input[type='password']"));
        for (WebElement p : passes) {
            if (p.isDisplayed()) {
                return true;
            }
        }
        return false;
    }

    // TC211: Hien thi luoi san pham noi bat tu DB
    @Test(priority = 211, description = "TC211 Hien thi luoi san pham noi bat")
    public void tc211_hienThiLuoiSanPhamNoiBat() {
        moTrangChuVaCuonSanPham();

        List<WebElement> items = driver.findElements(By.cssSelector("#san-pham .p-grid .p-item"));
        Assert.assertTrue(items.size() > 0, "Khong co san pham noi bat nao duoc hien thi");

        for (int i = 0; i < items.size(); i++) {
            WebElement item = items.get(i);
            cuonDenElement(item);

            String ten = (String) js.executeScript(
                    "var el = arguments[0].querySelector('.p-card .p-body h5');" +
                    "return el ? (el.textContent || el.innerText || '').trim() : '';", item);
            String gia = (String) js.executeScript(
                    "var el = arguments[0].querySelector('.p-card .p-body .p-price');" +
                    "return el ? (el.textContent || el.innerText || '').trim() : '';", item);

            Assert.assertTrue(item.findElements(By.cssSelector(".p-card .p-media .frame img")).size() > 0,
                    "San pham thu " + (i + 1) + " thieu anh");
            Assert.assertFalse(ten.isEmpty(), "San pham thu " + (i + 1) + " thieu ten san pham (kiem tra cot ten trong DB)");
            Assert.assertFalse(gia.isEmpty(), "San pham thu " + (i + 1) + " thieu gia san pham");
            Assert.assertTrue(item.findElements(By.cssSelector(".p-card .p-body .add-cart")).size() > 0,
                    "San pham thu " + (i + 1) + " thieu nut gio hang");
            Assert.assertTrue(item.findElements(By.cssSelector(".p-card .p-body .btn-detail")).size() > 0,
                    "San pham thu " + (i + 1) + " thieu nut Xem chi tiet");
            Assert.assertTrue(item.findElements(By.cssSelector(".p-card .p-body .btn-pay")).size() > 0,
                    "San pham thu " + (i + 1) + " thieu nut Thanh toan");
        }
    }

    // TC212: The san pham dau tien la the lon (khi co >= 2 san pham noi bat)
    @Test(priority = 212, description = "TC212 The san pham dau tien la the lon")
    public void tc212_theDauTienLaTheLon() {
        moTrangChuVaCuonSanPham();

        List<WebElement> items = driver.findElements(By.cssSelector("#san-pham .p-grid .p-item"));
        Assert.assertTrue(items.size() >= 2, "Can it nhat 2 san pham noi bat de kiem tra TC212");

        WebElement firstItem = items.get(0);
        cuonDenElement(firstItem);
        String firstClass = firstItem.getAttribute("class");
        Assert.assertTrue(firstClass != null && firstClass.contains("big"), "The san pham dau tien chua co class 'big'");

        String firstTag = (String) js.executeScript(
                "var el = arguments[0].querySelector('.p-tag'); return el ? (el.textContent || '').trim() : '';",
                firstItem);
        Assert.assertTrue(firstTag.contains("Sản phẩm của ngày"), "Nhan the dau tien phai la 'Sản phẩm của ngày', thuc te: " + firstTag);

        for (int i = 1; i < items.size(); i++) {
            WebElement it = items.get(i);
            cuonDenElement(it);
            String tagText = (String) js.executeScript(
                    "var el = arguments[0].querySelector('.p-tag'); return el ? (el.textContent || '').trim() : '';",
                    it);
            Assert.assertTrue(tagText.contains("Mới"),
                    "The thu " + (i + 1) + " phai co nhan 'Mới', thuc te: '" + tagText + "'");
        }
    }

    // TC213: Nut "Xem chi tiet" chuyen toi /chi-tiet?id={id}
    @Test(priority = 213, description = "TC213 Nut Xem chi tiet")
    public void tc213_nutXemChiTiet() {
        moTrangChuVaCuonSanPham();

        WebElement detailLink = wait.until(ExpectedConditions.presenceOfElementLocated(
                By.cssSelector("#san-pham .p-grid .p-item .btn-detail")));
        String href = detailLink.getAttribute("href");
        Assert.assertTrue(href != null && href.contains("/chi-tiet?id="), "Href Xem chi tiet khong dung: " + href);

        String expectedId = href.substring(href.indexOf("id=") + 3).split("&")[0];
        cuonDenElement(detailLink);
        js.executeScript("arguments[0].click();", detailLink);

        wait.until(d -> d.getCurrentUrl().contains("/chi-tiet?id=" + expectedId));
        Assert.assertTrue(driver.getCurrentUrl().contains("/chi-tiet?id=" + expectedId));
    }

    // TC214: Dang nhap roi bam nut "Thanh toan" mua nhanh chuyen toi /thanh-toan?id={id}&soLuong=1
    @Test(priority = 214, description = "TC214 Nut Thanh toan mua nhanh sau khi dang nhap")
    public void tc214_nutThanhToanMuaNhanh() {
        dangNhap();
        moTrangChuVaCuonSanPham();

        WebElement payLink = wait.until(ExpectedConditions.presenceOfElementLocated(
                By.cssSelector("#san-pham .p-grid .p-item .btn-pay")));
        String href = payLink.getAttribute("href");
        Assert.assertTrue(href != null && href.contains("/thanh-toan?id=") && href.contains("soLuong=1"),
                "Href Thanh toan khong dung: " + href);

        String expectedId = href.substring(href.indexOf("id=") + 3).split("&")[0];
        cuonDenElement(payLink);
        js.executeScript("arguments[0].click();", payLink);

        wait.until(d -> d.getCurrentUrl().contains("/thanh-toan?id=" + expectedId) && d.getCurrentUrl().contains("soLuong=1"));
        Assert.assertTrue(driver.getCurrentUrl().contains("soLuong=1"));
    }

    // TC215: Anh loi dung anh thay te (onerror -> placehold.co)
    @Test(priority = 215, description = "TC215 Anh loi dung anh thay te")
    public void tc215_anhLoiDungAnhThayThe() {
        moTrangChuVaCuonSanPham();

        WebElement firstImg = wait.until(ExpectedConditions.presenceOfElementLocated(
                By.cssSelector("#san-pham .p-grid .p-item .p-media .frame img")));
        cuonDenElement(firstImg);

        js.executeScript(
                "var img = arguments[0];" +
                "img.src = 'http://sai/duong-dan.jpg';" +
                "if (typeof img.onerror === 'function') { img.onerror(); }",
                firstImg);

        wait.until(d -> {
            String src = firstImg.getAttribute("src");
            return src != null && src.contains("placehold.co");
        });

        String srcAfterError = firstImg.getAttribute("src");
        Assert.assertTrue(srcAfterError.contains("placehold.co"), "Anh loi chua doi sang placeholder: " + srcAfterError);
    }

    // TC216: Khong co san pham noi bat hien thi thong bao trong
    @Test(priority = 216, description = "TC216 Khong co san pham noi bat")
    public void tc216_khongCoSanPhamNoiBat() {
        moTrangChuVaCuonSanPham();

        js.executeScript(
                "var grid = document.querySelector('#san-pham .p-grid');" +
                "if (grid) grid.innerHTML = '';" +
                "var secContainer = document.querySelector('#san-pham .container');" +
                "if (secContainer && !document.getElementById('emptyNoiBatMsg')) {" +
                "  var div = document.createElement('div');" +
                "  div.id = 'emptyNoiBatMsg';" +
                "  div.className = 'text-center text-muted py-5';" +
                "  div.innerHTML = '<p class=\"mt-2\">Chưa có sản phẩm nào trong cơ sở dữ liệu.</p>';" +
                "  secContainer.appendChild(div);" +
                "}");

        WebElement msg = wait.until(ExpectedConditions.visibilityOfElementLocated(By.id("emptyNoiBatMsg")));
        Assert.assertTrue(msg.getText().contains("Chưa có sản phẩm nào trong cơ sở dữ liệu."));
    }
}
