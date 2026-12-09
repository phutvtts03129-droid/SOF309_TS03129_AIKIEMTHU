package TrangChu_DieuHuong;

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
import org.testng.annotations.BeforeMethod;
import org.testng.annotations.Test;

import testutil.ChromeFactory;

public class MenuDieuHuongSeleniumTest {

    private WebDriver driver;
    private WebDriverWait wait;
    private JavascriptExecutor js;
    private String baseUrl;
    private String homeUrl;

    private boolean isHeadlessRun() {
        return Boolean.parseBoolean(System.getProperty("headless", "false"))
                || System.getenv("CI") != null;
    }

    @BeforeClass
    public void setUpClass() {
        baseUrl = System.getProperty("baseUrl", "http://localhost:8080/Restauren").replaceAll("/+$", "");
        homeUrl = baseUrl + "/trang-chu";

        boolean isHeadless = isHeadlessRun();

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

    @BeforeMethod
    public void moTrangChu() {
        if (!isHeadlessRun()) {
            driver.manage().window().setSize(new Dimension(1366, 900));
        }
        driver.get(homeUrl);
        wait.until(ExpectedConditions.presenceOfElementLocated(By.tagName("body")));
    }

    @AfterClass(alwaysRun = true)
    public void tearDownClass() {
        if (driver != null) {
            driver.quit();
        }
    }

    private void clickJs(WebElement el) {
        js.executeScript("arguments[0].scrollIntoView({block: 'center'});", el);
        js.executeScript("arguments[0].click();", el);
    }

    private WebElement findMenuLink(String text) {
        return wait.until(ExpectedConditions.presenceOfElementLocated(By.xpath(
                "//header[contains(@class,'site-header')]//nav//a[contains(normalize-space(.), '" + text + "')]"
                        + " | //header[contains(@class,'site-header')]//a[contains(normalize-space(.), '" + text + "')]"
        )));
    }

    // TC198: Menu "Trang chu" cuon ve #top va to active o desktop (>= 992px)
    @Test(priority = 198, description = "TC198 Menu Trang chu")
    public void tc198_menuTrangChu() {
        if (!isHeadlessRun()) {
            driver.manage().window().setSize(new Dimension(1280, 900));
        }

        WebElement target = wait.until(ExpectedConditions.presenceOfElementLocated(By.id("san-pham")));
        js.executeScript(
                "var html = document.documentElement;" +
                "var prev = html.style.scrollBehavior;" +
                "html.style.scrollBehavior = 'auto';" +
                "arguments[0].scrollIntoView({behavior: 'auto', block: 'center'});" +
                "html.style.scrollBehavior = prev;",
                target);

        wait.until(d -> ((Number) js.executeScript(
                "var se = document.scrollingElement || document.documentElement;" +
                "return Math.max(window.scrollY || 0, se ? se.scrollTop : 0, document.body.scrollTop || 0);"))
                .longValue() > 100);

        WebElement trangChuLink = wait.until(ExpectedConditions.elementToBeClickable(
                By.cssSelector(".main-nav a[href='#top']")));
        js.executeScript(
                "var html = document.documentElement;" +
                "var prev = html.style.scrollBehavior;" +
                "html.style.scrollBehavior = 'auto';" +
                "arguments[0].click();" +
                "window.scrollTo(0, 0);" +
                "html.style.scrollBehavior = prev;",
                trangChuLink);

        wait.until(d -> ((Number) js.executeScript(
                "var se = document.scrollingElement || document.documentElement;" +
                "return Math.max(window.scrollY || 0, se ? se.scrollTop : 0, document.body.scrollTop || 0);"))
                .longValue() < 80);

        String cls = trangChuLink.getAttribute("class");
        Assert.assertTrue(cls != null && cls.contains("active"), "Muc Trang chu chua duoc to active");
    }

    // TC199: Menu "Danh muc" mo trang /danh-muc
    @Test(priority = 199, description = "TC199 Menu Danh muc")
    public void tc199_menuDanhMuc() {
        WebElement danhMucLink = findMenuLink("Danh mục");
        clickJs(danhMucLink);

        wait.until(ExpectedConditions.urlContains("/danh-muc"));
        Assert.assertTrue(driver.getCurrentUrl().contains("/danh-muc"));
        Assert.assertFalse(driver.getPageSource().contains("HTTP Status 404")
                || driver.getPageSource().contains("HTTP Status 500"));
    }

    // TC200: Menu "San pham" cuon toi #san-pham
    @Test(priority = 200, description = "TC200 Menu San pham")
    public void tc200_menuSanPham() {
        WebElement sanPhamLink = findMenuLink("Sản phẩm");
        clickJs(sanPhamLink);

        WebElement target = wait.until(ExpectedConditions.presenceOfElementLocated(By.id("san-pham")));
        wait.until(d -> Math.abs(((Number) js.executeScript("return window.scrollY;")).doubleValue()
                - ((Number) js.executeScript("return arguments[0].getBoundingClientRect().top + window.scrollY;", target)).doubleValue()) < 350);
        Assert.assertTrue(target.isDisplayed());
    }

    // TC201: Menu "Khuyen mai" cuon toi #khuyen-mai
    @Test(priority = 201, description = "TC201 Menu Khuyen mai")
    public void tc201_menuKhuyenMai() {
        WebElement khuyenMaiLink = findMenuLink("Khuyến mãi");
        clickJs(khuyenMaiLink);

        WebElement target = wait.until(ExpectedConditions.presenceOfElementLocated(By.id("khuyen-mai")));
        wait.until(d -> Math.abs(((Number) js.executeScript("return window.scrollY;")).doubleValue()
                - ((Number) js.executeScript("return arguments[0].getBoundingClientRect().top + window.scrollY;", target)).doubleValue()) < 350);
        Assert.assertTrue(target.isDisplayed());
    }

    // TC202: Menu Combo / Tin tuc / Gioi thieu / Lien he cuon dung muc
    @Test(priority = 202, description = "TC202 Menu Combo, Tin tuc, Gioi thieu, Lien he")
    public void tc202_menuComboTinTucGioiThieuLienHe() {
        String[][] items = {
                {"Combo", "combo"},
                {"Tin tức", "tin-tuc"},
                {"Giới thiệu", "gioi-thieu"},
                {"Liên hệ", "lien-he"}
        };

        for (String[] item : items) {
            WebElement link = findMenuLink(item[0]);
            clickJs(link);

            WebElement section = wait.until(ExpectedConditions.presenceOfElementLocated(By.id(item[1])));
            Assert.assertNotNull(section, "Thieu muc #" + item[1]);
        }
    }

    // TC203: Nut Dang nhap / Dang ky tren header
    @Test(priority = 203, description = "TC203 Nut Dang nhap / Dang ky")
    public void tc203_nutDangNhapDangKy() {
        if (!isHeadlessRun()) {
            driver.manage().window().setSize(new Dimension(1280, 800));
        }

        WebElement loginLink = wait.until(ExpectedConditions.presenceOfElementLocated(By.xpath(
                "//header[contains(@class,'site-header')]//a[contains(@href,'dang-nhap') or contains(normalize-space(.),'Đăng nhập')]"
        )));
        clickJs(loginLink);
        wait.until(ExpectedConditions.urlContains("/dang-nhap"));
        Assert.assertTrue(driver.getCurrentUrl().contains("/dang-nhap"));

        driver.get(homeUrl);
        wait.until(ExpectedConditions.presenceOfElementLocated(By.tagName("body")));

        WebElement registerLink = wait.until(ExpectedConditions.presenceOfElementLocated(By.xpath(
                "//header[contains(@class,'site-header')]//a[contains(@href,'dang-ky') or contains(normalize-space(.),'Đăng ký')]"
        )));
        clickJs(registerLink);
        wait.until(ExpectedConditions.urlContains("/dang-ky"));
        Assert.assertTrue(driver.getCurrentUrl().contains("/dang-ky"));
    }

    // TC204: Nut "Len dau trang" (hien khi cuon > 500px, bam thi cuon ve dau)
    @Test(priority = 204, description = "TC204 Nut Len dau trang")
    public void tc204_nutLenDauTrang() {
        List<WebElement> backToTopList = driver.findElements(By.xpath(
                "//*[contains(@class,'back-to-top') or contains(@class,'scroll-top') or contains(@id,'backToTop') or contains(@id,'scrollTop') or @aria-label='Lên đầu trang']"
        ));
        Assert.assertFalse(backToTopList.isEmpty(), "Khong tim thay nut Len dau trang");
        WebElement btn = backToTopList.get(0);

        // Khi chua cuon > 500px thi nut chua hien
        js.executeScript("window.scrollTo(0, 100);");
        Assert.assertFalse(btn.isDisplayed(), "Nut Len dau trang phai an khi cuon <= 500px");

        // Cuon > 500px thi nut hien ra
        js.executeScript("window.scrollTo(0, 800);");
        wait.until(ExpectedConditions.visibilityOf(btn));
        Assert.assertTrue(btn.isDisplayed(), "Nut Len dau trang phai hien khi cuon > 500px");

        // Bam nut -> cuon ve dau trang
        js.executeScript("arguments[0].click();", btn);
        wait.until(d -> ((Number) js.executeScript("return window.scrollY;")).longValue() < 80);
        Assert.assertTrue(((Number) js.executeScript("return window.scrollY;")).longValue() < 80);
    }

    // TC205: The danh muc "Trai Cay Dac San" dan toi /danh-muc?ma=trai-cay-dac-san
    @Test(priority = 205, description = "TC205 The danh muc Trai Cay Dac San")
    public void tc205_theDanhMucTraiCayDacSan() {
        WebElement card = wait.until(ExpectedConditions.presenceOfElementLocated(By.xpath(
                "//section[@id='danh-muc']//a[contains(@href,'ma=trai-cay-dac-san') "
                        + "and contains(normalize-space(.), 'Trái Cây Đặc Sản')]"
        )));
        clickJs(card);

        wait.until(ExpectedConditions.urlContains("ma=trai-cay-dac-san"));
        String currentUrl = driver.getCurrentUrl();
        Assert.assertTrue(currentUrl.contains("/danh-muc") && currentUrl.contains("ma=trai-cay-dac-san"),
                "URL khong dung mong doi: " + currentUrl);
    }
}
