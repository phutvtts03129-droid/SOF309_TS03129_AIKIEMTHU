package Trangchu_KhuyenMai;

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

public class TrangChuF04SeleniumTest {

    private WebDriver driver;
    private WebDriverWait wait;
    private JavascriptExecutor js;

    private static final String BASE_URL = "http://localhost:8080/Restauren/trang-chu";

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

    private void moTrangChu() {
        driver.get(BASE_URL);
        wait.until(ExpectedConditions.presenceOfElementLocated(By.tagName("body")));
    }

    private void cuonDen(WebElement el) {
        js.executeScript(
                "var h = document.documentElement; var p = h.style.scrollBehavior;" +
                "h.style.scrollBehavior = 'auto';" +
                "arguments[0].scrollIntoView({behavior: 'auto', block: 'center'});" +
                "h.style.scrollBehavior = p;",
                el);
    }

    private boolean isCollapseOpen(String id) {
        WebElement el = driver.findElement(By.id(id));
        String cls = el.getAttribute("class");
        return cls != null && cls.contains("show");
    }

    // TC206: Dong ho dem nguoc Flash sale (giam moi giay, dinh dang 2 chu so)
    @Test(priority = 206, description = "TC206 Dong ho dem nguoc Flash sale")
    public void tc206_dongHoDemNguocFlashSale() throws InterruptedException {
        moTrangChu();

        WebElement flashSection = wait.until(ExpectedConditions.presenceOfElementLocated(By.cssSelector(".flash")));
        cuonDen(flashSection);
        Assert.assertTrue(flashSection.getText().contains("Combo rau củ gia đình – Giảm 25%"));

        WebElement hEl = driver.findElement(By.id("cdH"));
        WebElement mEl = driver.findElement(By.id("cdM"));
        WebElement sEl = driver.findElement(By.id("cdS"));

        String h1 = hEl.getText().trim();
        String m1 = mEl.getText().trim();
        String s1 = sEl.getText().trim();

        Assert.assertTrue(h1.matches("\\d{2}"), "Gio phai dinh dang 2 chu so: " + h1);
        Assert.assertTrue(m1.matches("\\d{2}"), "Phut phai dinh dang 2 chu so: " + m1);
        Assert.assertTrue(s1.matches("\\d{2}"), "Giay phai dinh dang 2 chu so: " + s1);

        // Cho qua giay moi de kiem tra dong ho dem nguoc
        wait.until(d -> !d.findElement(By.id("cdS")).getText().trim().equals(s1));

        String s2 = driver.findElement(By.id("cdS")).getText().trim();
        Assert.assertTrue(s2.matches("\\d{2}"), "Giay sau khi cap nhat phai dinh dang 2 chu so: " + s2);

        // Quan sat them ~3 giay de xac nhan tiep tuc thay doi
        Thread.sleep(3000);
        String s3 = driver.findElement(By.id("cdS")).getText().trim();
        Assert.assertNotEquals(s3, s2, "Dong ho dem nguoc khong tiep tuc chay sau 3 giay");
    }

    // TC207: FAQ mo mac dinh cau 1
    @Test(priority = 207, description = "TC207 FAQ mo mac dinh cau 1")
    public void tc207_faqMoMacDinhCau1() {
        moTrangChu();

        WebElement faqSec = wait.until(ExpectedConditions.presenceOfElementLocated(By.id("faq")));
        cuonDen(faqSec);

        WebElement btn1 = driver.findElement(By.cssSelector("button[data-bs-target='#f1']"));
        Assert.assertTrue(btn1.getText().contains("Thời gian giao hàng là bao lâu?"));
        Assert.assertTrue(isCollapseOpen("f1"), "Cau 1 (#f1) phai mo mac dinh");
        Assert.assertFalse(isCollapseOpen("f2"), "Cau 2 (#f2) phai dong mac dinh");
        Assert.assertFalse(isCollapseOpen("f3"), "Cau 3 (#f3) phai dong mac dinh");
    }

    // TC208: FAQ chi mo mot muc tai mot thoi diem (accordion)
    @Test(priority = 208, description = "TC208 FAQ chi mo mot muc tai mot thoi diem")
    public void tc208_faqChiMoMotMucTaiMotThoiDiem() {
        moTrangChu();

        WebElement btn2 = wait.until(ExpectedConditions.presenceOfElementLocated(By.cssSelector("button[data-bs-target='#f2']")));
        cuonDen(btn2);
        js.executeScript("arguments[0].click();", btn2);

        wait.until(d -> isCollapseOpen("f2") && !isCollapseOpen("f1"));
        Assert.assertTrue(isCollapseOpen("f2"), "Cau 2 phai mo sau khi bam");
        Assert.assertFalse(isCollapseOpen("f1"), "Cau 1 phai tu dong dong khi mo cau 2");
        Assert.assertFalse(isCollapseOpen("f3"), "Cau 3 phai van dong");

        WebElement btn3 = driver.findElement(By.cssSelector("button[data-bs-target='#f3']"));
        cuonDen(btn3);
        js.executeScript("arguments[0].click();", btn3);

        wait.until(d -> isCollapseOpen("f3") && !isCollapseOpen("f2"));
        Assert.assertTrue(isCollapseOpen("f3"), "Cau 3 phai mo sau khi bam");
        Assert.assertFalse(isCollapseOpen("f2"), "Cau 2 phai tu dong dong khi mo cau 3");
        Assert.assertFalse(isCollapseOpen("f1"), "Cau 1 phai van dong");
    }

    // TC209: Khoi phan hoi khach hang (3 phan hoi: Chi Thu Ha, Anh Minh Quan, Co Lan Anh)
    @Test(priority = 209, description = "TC209 Khoi phan hoi khach hang")
    public void tc209_khoiPhanHoiKhachHang() {
        moTrangChu();

        List<WebElement> testis = driver.findElements(By.cssSelector(".testi"));
        Assert.assertEquals(testis.size(), 3, "Phai hien thi dung 3 phan hoi khach hang");

        // Cuon qua khu vuc phan hoi de kich hoat AOS va hien thi day du
        cuonDen(testis.get(0));
        wait.until(d -> {
            String txt = (String) js.executeScript(
                    "return Array.from(document.querySelectorAll('.testi')).map(e => e.innerText || e.textContent || '').join(' | ');");
            return txt != null && txt.contains("Chị Thu Hà");
        });

        String allText = (String) js.executeScript(
                "return Array.from(document.querySelectorAll('.testi')).map(e => e.innerText || e.textContent || '').join(' | ');");

        Assert.assertTrue(allText.contains("Chị Thu Hà") && allText.contains("Quận 3, TP.HCM"),
                "Thieu thong tin Chi Thu Ha. Thuc te: " + allText);
        Assert.assertTrue(allText.contains("Anh Minh Quân") && allText.contains("Thủ Đức, TP.HCM"),
                "Thieu thong tin Anh Minh Quan. Thuc te: " + allText);
        Assert.assertTrue(allText.contains("Cô Lan Anh") && allText.contains("Bình Thạnh, TP.HCM"),
                "Thieu thong tin Co Lan Anh. Thuc te: " + allText);

        for (WebElement t : testis) {
            cuonDen(t);
            Assert.assertTrue(t.findElements(By.cssSelector(".stars i")).size() > 0, "Thieu so sao danh gia");
            String cardText = (String) js.executeScript("return (arguments[0].innerText || arguments[0].textContent || '').trim();", t);
            Assert.assertFalse(cardText.isEmpty(), "Noi dung phan hoi bi trong");
        }
    }

    // TC210: Khoi tin tuc & meo hay (3 bai: 28/10/2026, 22/10/2026, 15/10/2026 + nut "Doc tiep")
    @Test(priority = 210, description = "TC210 Khoi tin tuc & meo hay")
    public void tc210_khoiTinTucVaMeoHay() {
        moTrangChu();

        WebElement newsSec = wait.until(ExpectedConditions.presenceOfElementLocated(By.id("tin-tuc")));
        cuonDen(newsSec);

        List<WebElement> blogs = driver.findElements(By.cssSelector("#tin-tuc .blog-card"));
        Assert.assertEquals(blogs.size(), 3, "Phai hien thi dung 3 bai tin tuc");

        String[] expectedDates = {"28/10/2026", "22/10/2026", "15/10/2026"};
        for (int i = 0; i < blogs.size(); i++) {
            WebElement card = blogs.get(i);
            cuonDen(card);

            String dateText = card.findElement(By.cssSelector(".date")).getText().trim();
            Assert.assertEquals(dateText, expectedDates[i], "Ngay bai thu " + (i + 1) + " khong khop");

            WebElement moreLink = card.findElement(By.cssSelector("a.more"));
            Assert.assertTrue(moreLink.getText().contains("Đọc tiếp"), "Bai thu " + (i + 1) + " thieu nut 'Đọc tiếp'");
        }
    }
}
