package Chitiet;

import java.time.Duration;
import java.util.List;

import org.openqa.selenium.By;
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

public class ChiTietF10SeleniumTest {

    private WebDriver driver;
    private WebDriverWait wait;
    private final String baseUrl = "http://localhost:8080/Restauren";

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

        wait = new WebDriverWait(driver, Duration.ofSeconds(10));
    }

    @AfterClass(alwaysRun = true)
    public void tearDown() {
        if (driver != null) {
            driver.quit();
        }
    }

    @Test
    public void TC25_moChiTietTuTrangChu() {
        driver.get(baseUrl + "/trang-chu");

        By sp1Link = By.xpath("//section[@id='san-pham']//a[contains(@href,'/chi-tiet?id=1')]");
        By anyFeaturedDetailLink = By.cssSelector("#san-pham .p-card a.btn-detail[href*='/chi-tiet?id=']");

        WebElement detailLink = !driver.findElements(sp1Link).isEmpty()
                ? wait.until(ExpectedConditions.presenceOfElementLocated(sp1Link))
                : wait.until(ExpectedConditions.presenceOfElementLocated(anyFeaturedDetailLink));

        String href = detailLink.getAttribute("href");
        String expectedId = href.substring(href.indexOf("id=") + 3).split("&")[0];

        ((org.openqa.selenium.JavascriptExecutor) driver)
                .executeScript("arguments[0].scrollIntoView({block:'center'});", detailLink);
        wait.until(ExpectedConditions.elementToBeClickable(detailLink)).click();

        wait.until(ExpectedConditions.urlContains("/chi-tiet?id=" + expectedId));
        Assert.assertTrue(wait.until(ExpectedConditions.visibilityOfElementLocated(By.id("spName")))
                .getText().trim().length() > 0, "Thiếu tên sản phẩm");

        WebElement img = wait.until(ExpectedConditions.visibilityOfElementLocated(By.id("mainImg")));
        String src = img.getAttribute("src");
        Assert.assertTrue(src != null && !src.isBlank(), "Thiếu ảnh sản phẩm");

        String priceText = driver.findElement(By.id("unitPriceDisplay")).getText().trim();
        Assert.assertTrue(priceText.contains("₫"), "Thiếu giá sản phẩm, thực tế: " + priceText);

        String unitText = driver.findElement(By.cssSelector(".pb-row .unit")).getText().trim();
        Assert.assertFalse(unitText.isEmpty(), "Thiếu đơn vị tính");
    }

    @Test
    public void TC26_moChiTietTuDanhMuc() {
        driver.get(baseUrl + "/danh-muc");

        WebElement firstCardLink = wait.until(ExpectedConditions.elementToBeClickable(
                By.cssSelector("#productGrid .pcard a[href*='/chi-tiet?id=']")));
        String href = firstCardLink.getAttribute("href");
        String expectedId = href.substring(href.indexOf("id=") + 3).split("&")[0];

        firstCardLink.click();

        wait.until(ExpectedConditions.urlContains("/chi-tiet?id=" + expectedId));
        Assert.assertTrue(wait.until(ExpectedConditions.visibilityOfElementLocated(By.id("spName")))
                .getText().trim().length() > 0);
    }

    @Test
    public void TC27_hienThiMoTaVaXuatXu() {
        driver.get(baseUrl + "/chi-tiet?id=8");

        String ten = wait.until(ExpectedConditions.visibilityOfElementLocated(By.id("spName"))).getText().trim();
        String shortDesc = driver.findElement(By.cssSelector(".pd .desc")).getText().trim();
        String longDesc = driver.findElement(By.cssSelector("#mo-ta .long-desc")).getText().trim();
        String originText = driver.findElement(By.xpath("//div[contains(@class,'spec')][.//small[text()='Xuất xứ']]//b"))
                .getText().trim();

        Assert.assertTrue(ten.contains("Bơ Sáp 034"), "Tên sản phẩm không đúng, thực tế: " + ten);
        Assert.assertFalse(shortDesc.isEmpty(), "Thiếu mô tả ngắn");
        Assert.assertFalse(longDesc.isEmpty(), "Thiếu mô tả chi tiết");
        Assert.assertFalse(originText.isEmpty(), "Thiếu xuất xứ");
    }

    @Test
    public void TC28_maSanPhamKhongTonTai() {
        driver.get(baseUrl + "/chi-tiet?id=99999");

        wait.until(d -> !d.getCurrentUrl().contains("/chi-tiet?id=99999"));
        String pageSource = driver.getPageSource();
        Assert.assertFalse(pageSource.contains("HTTP Status 500") || pageSource.contains("Exception"),
                "Trang bị lỗi server khi truy cập id=99999");
        Assert.assertTrue(driver.getCurrentUrl().contains("/trang-chu")
                || pageSource.toLowerCase().contains("không tìm thấy"),
                "Không chuyển về trang chủ hoặc hiển thị thông báo phù hợp");
    }

    @Test
    public void TC29_maSanPhamKhongPhaiSo() {
        driver.get(baseUrl + "/chi-tiet?id=abc");

        wait.until(d -> !d.getCurrentUrl().contains("/chi-tiet?id=abc"));
        String pageSource = driver.getPageSource();
        Assert.assertFalse(pageSource.contains("java.") || pageSource.contains("Stack trace")
                || pageSource.contains("NumberFormatException") || pageSource.contains("HTTP Status 500"),
                "Trang lộ lỗi kỹ thuật khi truy cập id=abc");
        Assert.assertTrue(driver.getCurrentUrl().contains("/trang-chu"),
                "Kỳ vọng chuyển về trang chủ, URL thực tế: " + driver.getCurrentUrl());
    }

    @Test
    public void TC30_tuChiTietSangThanhToan() {
        String targetId = "1";
        driver.get(baseUrl + "/chi-tiet?id=" + targetId);

        WebElement qtyInput = wait.until(ExpectedConditions.visibilityOfElementLocated(By.id("soLuong")));
        WebElement incBtn = driver.findElement(By.cssSelector(".qty-row button[aria-label='Tăng']"));

        String maxAttr = qtyInput.getAttribute("max");
        int maxQty = (maxAttr != null && !maxAttr.isBlank()) ? Integer.parseInt(maxAttr) : 99;
        int targetQty = maxQty >= 2 ? 2 : 1;

        if (targetQty > 1) {
            incBtn.click();
            wait.until(d -> "2".equals(driver.findElement(By.id("soLuong")).getAttribute("value")));
        }
        String expectedQty = qtyInput.getAttribute("value").trim();

        WebElement buyBtn = wait.until(ExpectedConditions.elementToBeClickable(By.cssSelector(".buy-card .btn-buy")));
        buyBtn.click();

        wait.until(d -> d.getCurrentUrl().contains("/thanh-toan") || d.getCurrentUrl().contains("/dang-nhap"));

        if (driver.getCurrentUrl().contains("/dang-nhap")) {
            By passwordInputBy = By.cssSelector("input[type='password']");

            // Kéo dây đèn / bấm vào đèn để hiện form đăng nhập nếu ô mật khẩu chưa hiển thị
            if (driver.findElements(passwordInputBy).stream().noneMatch(WebElement::isDisplayed)) {
                By lampCordOrTriggerBy = By.xpath(
                        "//*[contains(.,'Kéo dây để thắp sáng')]"
                        + " | //*[contains(@class,'cord') or contains(@class,'pull') or contains(@class,'lamp') or contains(@id,'cord') or contains(@id,'pull') or contains(@id,'lamp')]");
                List<WebElement> candidates = driver.findElements(lampCordOrTriggerBy);
                boolean clicked = false;
                for (WebElement el : candidates) {
                    if (el.isDisplayed()) {
                        try {
                            el.click();
                        } catch (Exception ex) {
                            ((org.openqa.selenium.JavascriptExecutor) driver)
                                    .executeScript("arguments[0].click();", el);
                        }
                        clicked = true;
                        break;
                    }
                }
                // Dự phòng: click vào khu vực dây kéo phía dưới bên phải đèn nếu là canvas/svg
                if (!clicked && !candidates.isEmpty()) {
                    WebElement target = candidates.get(0);
                    org.openqa.selenium.Rectangle rect = target.getRect();
                    new org.openqa.selenium.interactions.Actions(driver)
                            .moveToElement(target, rect.getWidth() / 4, rect.getHeight() / 4)
                            .click()
                            .perform();
                }
            }

            WebElement passField = wait.until(ExpectedConditions.visibilityOfElementLocated(passwordInputBy));
            By userFieldBy = By.cssSelector(
                    "input[name='username'], input[name='tenDangNhap'], input[name='user'], input[name='email'], input:not([type='password']):not([type='hidden']):not([type='checkbox']):not([type='radio'])");
            WebElement userField = wait.until(ExpectedConditions.visibilityOfElementLocated(userFieldBy));

            userField.clear();
            userField.sendKeys("thienphuttv");
            passField.clear();
            passField.sendKeys("123456");

            WebElement submitBtn = passField.findElement(By.xpath(
                    "./ancestor::form[1]//button[@type='submit' or not(@type)] | ./ancestor::form[1]//input[@type='submit']"));
            submitBtn.click();

            wait.until(d -> !d.getCurrentUrl().contains("/dang-nhap"));

            String targetCheckoutUrl = baseUrl + "/thanh-toan?id=" + targetId + "&soLuong=" + expectedQty;
            if (!driver.getCurrentUrl().contains("/thanh-toan")) {
                driver.get(targetCheckoutUrl);
            }
        }

        String currentUrl = driver.getCurrentUrl();
        Assert.assertTrue(currentUrl.contains("/thanh-toan"),
                "Không chuyển tới /thanh-toan, URL thực tế: " + currentUrl);
        Assert.assertTrue(currentUrl.contains("id=" + targetId),
                "URL thiếu hoặc sai id=" + targetId + ", thực tế: " + currentUrl);
        Assert.assertTrue(currentUrl.contains("soLuong=" + expectedQty),
                "URL thiếu hoặc sai soLuong=" + expectedQty + ", thực tế: " + currentUrl);
        Assert.assertFalse(driver.getPageSource().contains("HTTP Status 500"),
                "Trang /thanh-toan bị lỗi 500");
    }
}
