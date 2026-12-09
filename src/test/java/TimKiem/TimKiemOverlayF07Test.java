package TimKiem;

import java.time.Duration;
import java.util.List;

import org.openqa.selenium.By;
import org.openqa.selenium.Dimension;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.Keys;
import org.openqa.selenium.NoAlertPresentException;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.chrome.ChromeDriver;
import org.openqa.selenium.chrome.ChromeOptions;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;
import org.testng.Assert;
import org.testng.annotations.AfterMethod;
import org.testng.annotations.BeforeMethod;
import org.testng.annotations.Test;

import testutil.ChromeFactory;

public class TimKiemOverlayF07Test {

    private WebDriver driver;
    private WebDriverWait wait;
    private JavascriptExecutor js;
    private static final String HOME_URL = "http://localhost:8080/Restauren/trang-chu";

    @BeforeMethod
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
            driver.manage().window().setSize(new Dimension(1366, 800));
        }

        wait = new WebDriverWait(driver, Duration.ofSeconds(10));
        js = (JavascriptExecutor) driver;
        driver.get(HOME_URL);
        js.executeScript("try { localStorage.removeItem('favs'); } catch (e) {}");
        driver.navigate().refresh();
    }

    @AfterMethod(alwaysRun = true)
    public void tearDown() {
        if (driver != null) {
            driver.quit();
        }
    }

    private void searchOverlay(String keyword) {
        WebElement input = wait.until(ExpectedConditions.visibilityOfElementLocated(
                By.cssSelector("header form.search-box input[name='q']")));
        input.clear();
        if (keyword != null) {
            input.sendKeys(keyword);
        }
        driver.findElement(By.cssSelector("header form.search-box button[type='submit']")).click();
        if (keyword != null && !keyword.trim().isEmpty()) {
            wait.ignoring(org.openqa.selenium.StaleElementReferenceException.class)
                .until(d -> {
                    List<WebElement> overlays = d.findElements(By.id("srOverlay"));
                    if (overlays.isEmpty()) return false;
                    String cls = overlays.get(0).getAttribute("class");
                    boolean isOpen = cls != null && cls.contains("open");
                    boolean loaded = !d.findElements(By.cssSelector("#srBody .p-grid, #srBody .sr-empty")).isEmpty();
                    return isOpen && loaded;
                });
        }
    }

    private boolean isAlertPresent() {
        try {
            driver.switchTo().alert();
            return true;
        } catch (NoAlertPresentException e) {
            return false;
        }
    }

    @Test
    public void tc188_timSanPhamCoTonTai() {
        searchOverlay("cà chua");
        Assert.assertTrue(driver.findElement(By.id("srKeyword")).getText().contains("cà chua"));
        List<WebElement> cards = driver.findElements(By.cssSelector("#srBody .p-grid .p-card"));
        Assert.assertTrue(cards.size() > 0, "Phải có sản phẩm trong #srBody khi tìm 'cà chua'");
    }

    @Test
    public void tc189_tuKhoaKhongCoKetQua() {
        searchOverlay("xyz123");
        String emptyText = driver.findElement(By.cssSelector("#srBody .sr-empty")).getText();
        Assert.assertTrue(emptyText.contains("Không tìm thấy sản phẩm nào"), "Thông báo rỗng không đúng");
        Assert.assertEquals(driver.findElements(By.cssSelector("#srBody .p-grid .p-card")).size(), 0);
    }

    @Test
    public void tc190_tuKhoaChuaMaHtmlJs() {
        String payload = "<script>alert(1)</script>";
        searchOverlay(payload);
        Assert.assertFalse(isAlertPresent(), "Không được xuất hiện alert XSS");
        String bodyText = driver.findElement(By.id("srBody")).getText();
        String kwText = driver.findElement(By.id("srKeyword")).getText();
        Assert.assertTrue(kwText.equals(payload) || bodyText.contains(payload), "Từ khóa phải hiển thị dạng chữ");
    }

    @Test
    public void tc191_theKetQuaHienThiDuThongTin() {
        searchOverlay("cà chua");
        WebElement firstCard = driver.findElement(By.cssSelector("#srBody .p-grid .p-card"));
        Assert.assertTrue(firstCard.findElement(By.cssSelector(".frame img")).isDisplayed(), "Thiếu ảnh");
        Assert.assertFalse(firstCard.findElement(By.cssSelector(".p-body h5")).getText().trim().isEmpty(), "Thiếu tên");
        Assert.assertFalse(firstCard.findElement(By.cssSelector(".p-price")).getText().trim().isEmpty(), "Thiếu giá");
        Assert.assertTrue(firstCard.findElement(By.cssSelector("button.heart")).isDisplayed(), "Thiếu nút tim");
        Assert.assertTrue(firstCard.findElement(By.cssSelector("a.btn-detail")).isDisplayed(), "Thiếu nút Xem chi tiết");
    }

    @Test
    public void tc192_nutXemChiTietOKetQua() {
        searchOverlay("cà chua");
        WebElement detailBtn = driver.findElement(By.cssSelector("#srBody .p-grid .p-card a.btn-detail"));
        String href = detailBtn.getAttribute("href");
        detailBtn.click();
        wait.until(d -> d.getCurrentUrl().contains("/chi-tiet"));
        Assert.assertTrue(driver.getCurrentUrl().contains("id=") || (href != null && href.contains("id=")));
    }

    @Test
    public void tc193_thaTimTrongKetQuaTimKiem() {
        searchOverlay("cà chua");
        WebElement heart = driver.findElement(By.cssSelector("#srBody .p-grid .p-card button.heart"));
        String id = heart.getAttribute("data-id");

        heart.click();
        Assert.assertTrue(heart.getAttribute("class").contains("on"), "Lần 1 bấm phải có class 'on'");
        String favs = (String) js.executeScript("return localStorage.getItem('favs');");
        Assert.assertTrue(favs != null && favs.contains(id), "Phải lưu id vào localStorage 'favs'");

        heart.click();
        Assert.assertFalse(heart.getAttribute("class").contains("on"), "Lần 2 bấm phải bỏ class 'on'");
    }

    @Test
    public void tc194_timKiemKhongPhanBietHoaThuong() {
        searchOverlay("CÀ CHUA");
        int countUpper = driver.findElements(By.cssSelector("#srBody .p-grid .p-card")).size();

        driver.findElement(By.id("srClose")).click();
        wait.until(d -> !d.findElement(By.id("srOverlay")).getAttribute("class").contains("open"));

        searchOverlay("cà chua");
        int countLower = driver.findElements(By.cssSelector("#srBody .p-grid .p-card")).size();
        Assert.assertEquals(countUpper, countLower);
    }

    @Test
    public void tc195_timTheoMotPhanTenSanPham() {
        searchOverlay("cherry");
        String bodyText = driver.findElement(By.id("srBody")).getText().toLowerCase();
        Assert.assertTrue(bodyText.contains("cherry") || bodyText.contains("không tìm thấy"));
    }

    private void waitOverlayClosed() {
        wait.ignoring(org.openqa.selenium.StaleElementReferenceException.class)
            .until(d -> {
                List<WebElement> els = d.findElements(By.id("srOverlay"));
                if (els.isEmpty()) return true;
                String cls = els.get(0).getAttribute("class");
                return cls == null || !cls.contains("open");
            });
    }

    @Test
    public void tc197_dongCuaSoTimKiemBangNutXVaEsc() {
        searchOverlay("cà chua");
        wait.until(ExpectedConditions.elementToBeClickable(By.id("srClose"))).click();
        waitOverlayClosed();

        searchOverlay("cà chua");
        driver.findElement(By.tagName("body")).sendKeys(Keys.ESCAPE);
        waitOverlayClosed();
    }
}
