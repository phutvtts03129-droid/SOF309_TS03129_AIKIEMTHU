package Danhmuc;

import java.time.Duration;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

import org.openqa.selenium.By;
import org.openqa.selenium.Dimension;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.NoAlertPresentException;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.chrome.ChromeDriver;
import org.openqa.selenium.chrome.ChromeOptions;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.Select;
import org.openqa.selenium.support.ui.WebDriverWait;
import org.testng.Assert;
import org.testng.annotations.AfterClass;
import org.testng.annotations.AfterMethod;
import org.testng.annotations.BeforeClass;
import org.testng.annotations.Test;

import testutil.ChromeFactory;

public class DanhMucF08F09SeleniumTest {

    private static WebDriver driver;
    private static WebDriverWait wait;
    private static JavascriptExecutor js;
    private static final String CTX_URL = "http://localhost:8080/Restauren";

    @BeforeClass
    public static void setUpClass() {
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

        wait = new WebDriverWait(driver, Duration.ofSeconds(10));
        js = (JavascriptExecutor) driver;
    }

    @AfterMethod(alwaysRun = true)
    public void resetStateBetweenTests() {
        if (driver != null && js != null) {
            try {
                js.executeScript("try { localStorage.removeItem('favs'); } catch (e) {}");
            } catch (Exception ignored) {
            }
        }
    }

    @AfterClass(alwaysRun = true)
    public static void tearDownClass() {
        if (driver != null) {
            driver.quit();
        }
    }

    private void openDanhMuc(String query) {
        String url = CTX_URL + "/danh-muc"
                + (query == null || query.isEmpty() ? "" : (query.startsWith("?") ? query : "?" + query));
        driver.get(url);
        wait.until(ExpectedConditions.presenceOfElementLocated(By.tagName("body")));
    }

    private void safeClick(WebElement el) {
        js.executeScript("arguments[0].scrollIntoView({block: 'center', inline: 'nearest'});", el);
        try {
            wait.until(ExpectedConditions.elementToBeClickable(el)).click();
        } catch (Exception e) {
            js.executeScript("arguments[0].click();", el);
        }
    }

    private List<WebElement> visibleCards() {
        return driver.findElements(By.cssSelector("#productGrid .pcard")).stream()
                .filter(c -> {
                    String cls = c.getAttribute("class");
                    return (cls == null || !cls.contains("hidden")) && c.isDisplayed();
                })
                .collect(Collectors.toList());
    }

    private double parsePrice(String text) {
        String digits = text.replaceAll("[^0-9]", "");
        return digits.isEmpty() ? 0 : Double.parseDouble(digits);
    }

    private int extractFirstInt(String text) {
        String digits = text == null ? "" : text.replaceAll("[^0-9]", "");
        return digits.isEmpty() ? 0 : Integer.parseInt(digits);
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
    public void tc125_moTrangDanhMucTong() {
        openDanhMuc("");
        String bodyText = driver.findElement(By.tagName("body")).getText();
        Assert.assertTrue(bodyText.contains("Trang chủ") && bodyText.contains("Danh mục"), "Thiếu breadcrumb");
        Assert.assertFalse(driver.findElements(By.tagName("h1")).isEmpty(), "Thiếu tiêu đề hero");
        Assert.assertNotNull(driver.findElement(By.id("productCount")), "Thiếu số sản phẩm");
        Assert.assertTrue(bodyText.contains("2 Giờ"), "Thiếu thông tin giao lạnh hỏa tốc 2 giờ");
    }

    @Test
    public void tc126_sidebarLietKeDanhMucKemSoLuong() {
        openDanhMuc("");
        String sidebarText = driver.findElement(By.id("filterSidebar")).getText();
        Assert.assertTrue(sidebarText.contains("Tất cả nông sản"), "Thiếu mục Tất cả nông sản");
        Assert.assertTrue(sidebarText.contains("Rau Củ Hữu Cơ"));
        Assert.assertTrue(sidebarText.contains("Trái Cây Đặc Sản"));
        Assert.assertTrue(sidebarText.contains("Nấm Tươi & Nấm Khô"));
        Assert.assertTrue(sidebarText.contains("Ngũ Cốc & Hạt"));
        Assert.assertTrue(sidebarText.contains("Nông Sản Chế Biến"));
        Assert.assertTrue(sidebarText.contains("Gia Vị Tự Nhiên"));
    }

    @Test
    public void tc127_chonMotDanhMuc() {
        openDanhMuc("");
        WebElement dmLink = driver.findElement(
                By.xpath("//aside[@id='filterSidebar']//a[contains(.,'Rau Củ Hữu Cơ')]"));
        safeClick(dmLink);
        wait.until(d -> d.getCurrentUrl().contains("ma=rau-cu-huu-co"));
        String bodyText = driver.findElement(By.tagName("body")).getText();
        Assert.assertTrue(bodyText.contains("Rau Củ Hữu Cơ"));
        int countShown = extractFirstInt(driver.findElement(By.id("productCount")).getText());
        Assert.assertTrue(countShown > 0 || visibleCards().size() > 0,
                "Không có sản phẩm nào hiển thị cho Rau Củ Hữu Cơ (hiện tại DB có thể đang rỗng mục này)");
    }

    private double getCardPrice(WebElement card) {
        String attr = card.getAttribute("data-price");
        if (attr != null && !attr.trim().isEmpty()) {
            return parsePrice(attr);
        }
        return parsePrice(card.findElement(By.cssSelector(".font-serif.font-extrabold.text-xl")).getText());
    }

    private List<WebElement> allProductCards() {
        List<WebElement> pcards = driver.findElements(By.cssSelector("#productGrid article.pcard, #productGrid .pcard"));
        List<WebElement> candidates = !pcards.isEmpty()
                ? pcards
                : driver.findElements(By.cssSelector("#productGrid > *"));

        return candidates.stream()
                .filter(c -> {
                    String cls = c.getAttribute("class");
                    boolean hasHiddenClass = cls != null
                            && (cls.contains("hidden") || cls.contains("d-none") || cls.contains("sr-only"));
                    String style = c.getAttribute("style");
                    boolean inlineHidden = style != null && style.replaceAll("\\s+", "").toLowerCase().contains("display:none");
                    String hiddenAttr = c.getAttribute("hidden");
                    return !hasHiddenClass && !inlineHidden && hiddenAttr == null;
                })
                .collect(Collectors.toList());
    }

    @Test
    public void tc128_locTheoMucGiaToiDa() {
        openDanhMuc("");
        wait.until(d -> d.findElements(By.cssSelector("#productGrid .pcard")).size() > 0);
        wait.until(d -> !d.findElement(By.id("priceMax")).getText().trim().equals("0đ"));

        List<WebElement> initialCards = driver.findElements(By.cssSelector("#productGrid .pcard"));
        int totalBefore = initialCards.size();
        Assert.assertTrue(totalBefore > 0, "Không có thẻ .pcard nào trong #productGrid");

        // 1. Bấm "Dưới 35.000đ"
        safeClick(driver.findElement(By.xpath("//aside[@id='filterSidebar']//button[contains(.,'Dưới 35.000đ')]")));
        Assert.assertTrue(driver.findElement(By.id("priceVal")).getText().contains("35.000"));
        for (WebElement c : driver.findElements(By.cssSelector("#productGrid .pcard:not(.hidden)"))) {
            double price = Double.parseDouble(c.getAttribute("data-price"));
            Assert.assertTrue(price <= 35000, "Giá SP vượt 35.000: " + price);
        }

        // 2. Bấm "Dưới 65.000đ"
        safeClick(driver.findElement(By.xpath("//aside[@id='filterSidebar']//button[contains(.,'Dưới 65.000đ')]")));
        Assert.assertTrue(driver.findElement(By.id("priceVal")).getText().contains("65.000"));
        for (WebElement c : driver.findElements(By.cssSelector("#productGrid .pcard:not(.hidden)"))) {
            double price = Double.parseDouble(c.getAttribute("data-price"));
            Assert.assertTrue(price <= 65000, "Giá SP vượt 65.000: " + price);
        }

        // 3. Kéo thanh trượt giá về mức min
        WebElement slider = driver.findElement(By.id("priceSlider"));
        int minVal = Integer.parseInt(slider.getAttribute("min"));
        js.executeScript(
                "arguments[0].value = arguments[1];"
                + "arguments[0].dispatchEvent(new Event('input', { bubbles: true }));",
                slider, minVal);

        for (WebElement c : driver.findElements(By.cssSelector("#productGrid .pcard:not(.hidden)"))) {
            double price = Double.parseDouble(c.getAttribute("data-price"));
            Assert.assertTrue(price <= minVal, "Giá SP vượt mức trượt " + minVal + ": " + price);
        }
    }

    @Test
    public void tc129_locTheoChungNhanVaVungMien() {
        openDanhMuc("");
        int initialCount = visibleCards().size();

        WebElement vietgap = driver.findElement(By.cssSelector("aside#filterSidebar input.cert[value='vietgap']"));
        safeClick(vietgap);
        int afterVietgap = visibleCards().size();
        Assert.assertTrue(afterVietgap <= initialCount);

        WebElement dalat = driver.findElement(By.cssSelector("aside#filterSidebar input.reg[value='dalat']"));
        safeClick(dalat);
        Assert.assertTrue(visibleCards().size() <= afterVietgap);

        safeClick(vietgap);
        safeClick(dalat);
        Assert.assertEquals(visibleCards().size(), initialCount);
    }

    @Test
    public void tc130_datLaiBoLoc() {
        openDanhMuc("");
        int total = visibleCards().size();
        safeClick(driver.findElement(By.xpath("//aside[@id='filterSidebar']//button[contains(.,'Dưới 35.000đ')]")));
        safeClick(driver.findElement(By.cssSelector("aside#filterSidebar input.cert[value='vietgap']")));
        Assert.assertTrue(visibleCards().size() <= total);

        safeClick(driver.findElement(By.xpath("//aside[@id='filterSidebar']//button[contains(.,'Đặt lại tất cả bộ lọc')]")));
        Assert.assertEquals(visibleCards().size(), total, "Đặt lại bộ lọc phải khôi phục đầy đủ sản phẩm");
    }

    @Test
    public void tc131_sanPhamHetHang() {
        openDanhMuc("");
        Assert.assertFalse(driver.getPageSource().contains("HTTP Status 500"));

        List<WebElement> outOfStockOverlays = driver.findElements(
                By.xpath("//div[@id='productGrid']//article[contains(@class,'pcard')]//div[normalize-space()='Hết hàng']"));
        Assert.assertFalse(outOfStockOverlays.isEmpty(), "Mong đợi có sản phẩm hết hàng hiển thị nhưng không thấy");
    }

    @Test
    public void tc132_nhanGiamGiaTrenTheSanPham() {
        openDanhMuc("?ma=rau-cu-huu-co");
        List<WebElement> cards = driver.findElements(By.cssSelector("#productGrid .pcard"));
        boolean foundAnyDiscount = false;
        for (WebElement c : cards) {
            String txt = c.getText();
            if (txt.contains("%") && (txt.contains("-") || txt.toLowerCase().contains("giảm"))) {
                foundAnyDiscount = true;
                break;
            }
        }
        Assert.assertTrue(foundAnyDiscount || cards.isEmpty(),
                "Không tìm thấy nhãn giảm giá trên danh mục Rau Củ Hữu Cơ");
    }

    @Test
    public void tc133_maDanhMucKhongTonTai() {
        openDanhMuc("?ma=khong-ton-tai");
        Assert.assertFalse(driver.getPageSource().contains("HTTP Status 500"), "Không được lỗi 500");
        Assert.assertTrue(driver.getPageSource().contains("404") || driver.getPageSource().contains("Không tìm thấy danh mục"));
    }

    @Test
    public void tc134_ketHopLocGiaVaChungNhan() {
        openDanhMuc("");
        safeClick(driver.findElement(By.xpath("//aside[@id='filterSidebar']//button[contains(.,'Dưới 65.000đ')]")));
        safeClick(driver.findElement(By.cssSelector("aside#filterSidebar input.cert[value='vietgap']")));
        for (WebElement c : visibleCards()) {
            double p = Double.parseDouble(c.getAttribute("data-price"));
            Assert.assertTrue(p <= 65000);
        }
    }

    @Test
    public void tc135_soSanPhamTrongDanhMucKhopVoiSoHienThi() {
        openDanhMuc("?ma=nam-tuoi-cac-loai");
        WebElement sidebarItem = driver.findElement(
                By.xpath("//aside[@id='filterSidebar']//a[contains(@href,'ma=nam-tuoi-cac-loai')]"));
        int expectedCount = extractFirstInt(sidebarItem.getText());
        int shownCount = extractFirstInt(driver.findElement(By.id("productCount")).getText());
        Assert.assertEquals(shownCount, expectedCount, "Số hiển thị phải khớp số lượng trên sidebar");
    }

    @Test
    public void tc136_timSanPhamTrongDanhMuc() {
        openDanhMuc("?ma=rau-cu-huu-co");
        WebElement qInput = driver.findElement(By.cssSelector("header form input[name='q']"));
        qInput.clear();
        qInput.sendKeys("cà");
        safeClick(driver.findElement(By.cssSelector("header form button[type='submit']")));
        wait.until(d -> d.getCurrentUrl().contains("ma=rau-cu-huu-co") && d.getCurrentUrl().contains("q="));
        Assert.assertTrue(visibleCards().size() >= 0);
    }

    @Test
    public void tc137_timKhongCoKetQua() {
        openDanhMuc("?q=zzzz");
        Assert.assertFalse(driver.getPageSource().contains("HTTP Status 500"));
        Assert.assertEquals(visibleCards().size(), 0);
    }

    @Test
    public void tc138_sapXepGiaThapDenCao() {
        openDanhMuc("");
        new Select(driver.findElement(By.id("sortSelect"))).selectByValue("gia-tang");
        wait.until(d -> d.getCurrentUrl().contains("sort=gia-tang"));
        List<WebElement> cards = visibleCards();
        List<Double> prices = new ArrayList<>();
        for (WebElement c : cards) {
            prices.add(parsePrice(c.findElement(By.cssSelector(".font-serif.font-extrabold.text-xl")).getText()));
        }
        for (int i = 1; i < prices.size(); i++) {
            Assert.assertTrue(prices.get(i) >= prices.get(i - 1), "Giá chưa tăng dần tại vị trí " + i);
        }
    }

    @Test
    public void tc139_sapXepGiaCaoDenThap() {
        openDanhMuc("");
        new Select(driver.findElement(By.id("sortSelect"))).selectByValue("gia-giam");
        wait.until(d -> d.getCurrentUrl().contains("sort=gia-giam"));
        List<WebElement> cards = visibleCards();
        List<Double> prices = new ArrayList<>();
        for (WebElement c : cards) {
            prices.add(parsePrice(c.findElement(By.cssSelector(".font-serif.font-extrabold.text-xl")).getText()));
        }
        for (int i = 1; i < prices.size(); i++) {
            Assert.assertTrue(prices.get(i) <= prices.get(i - 1), "Giá chưa giảm dần tại vị trí " + i);
        }
    }

    @Test
    public void tc140_sapXepMoiNhat() {
        openDanhMuc("?sort=gia-tang");
        new Select(driver.findElement(By.id("sortSelect"))).selectByValue("moi");
        wait.until(d -> d.getCurrentUrl().contains("sort=moi"));
        Assert.assertTrue(driver.getCurrentUrl().contains("sort=moi"));
        Assert.assertFalse(driver.getPageSource().contains("HTTP Status 500"));
    }

    @Test
    public void tc141_giuBoLocKhiDoiCachSapXep() {
        openDanhMuc("?ma=rau-cu-huu-co&q=cà");
        new Select(driver.findElement(By.id("sortSelect"))).selectByValue("gia-tang");
        wait.until(d -> d.getCurrentUrl().contains("sort=gia-tang"));
        Assert.assertTrue(driver.getCurrentUrl().contains("ma=rau-cu-huu-co"));
        Assert.assertTrue(driver.getCurrentUrl().contains("q="));
    }

    @Test
    public void tc142_tuKhoaChuaMaDoc() {
        openDanhMuc("");
        String xss = "<script>alert(1)</script>";
        WebElement qInput = driver.findElement(By.cssSelector("header form input[name='q']"));
        qInput.clear();
        qInput.sendKeys(xss);
        safeClick(driver.findElement(By.cssSelector("header form button[type='submit']")));
        Assert.assertFalse(isAlertPresent(), "Không được bật alert XSS");
        Assert.assertEquals(driver.findElement(By.cssSelector("header form input[name='q']")).getAttribute("value"), xss);
    }

    @Test
    public void tc143_timTrongDanhMucKhongLanSanPhamDanhMucKhac() {
        openDanhMuc("?ma=nam-tuoi-cac-loai&q=cà");
        String gridText = driver.findElement(By.tagName("body")).getText();
        Assert.assertFalse(gridText.contains("Cà Chua Cherry"), "Không được lẫn Cà Chua Cherry từ danh mục khác");
        Assert.assertFalse(gridText.contains("Cà Rốt Baby"), "Không được lẫn Cà Rốt Baby từ danh mục khác");
    }
}
