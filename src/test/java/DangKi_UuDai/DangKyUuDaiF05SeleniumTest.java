package DangKi_UuDai;

import java.time.Duration;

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

public class DangKyUuDaiF05SeleniumTest {

    private WebDriver driver;
    private WebDriverWait wait;
    private JavascriptExecutor js;

    private static final String BASE_URL = "http://localhost:8080/Restauren/trang-chu";

    // Dung email dong theo timestamp de tranh trung khi chay lai nhieu lan
    private static final String EMAIL_HOP_LE = "tester01_" + System.currentTimeMillis() + "@gmail.com";
    private static final String EMAIL_LUU_DB = "tester02_" + System.currentTimeMillis() + "@gmail.com";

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

    private void cuonDenUuDai() {
        WebElement sec = wait.until(ExpectedConditions.presenceOfElementLocated(By.id("uu-dai")));
        js.executeScript(
                "var h = document.documentElement; var p = h.style.scrollBehavior;" +
                "h.style.scrollBehavior = 'auto';" +
                "arguments[0].scrollIntoView({behavior: 'auto', block: 'center'});" +
                "h.style.scrollBehavior = p;",
                sec);
    }

    private WebElement layInputEmail() {
        return wait.until(ExpectedConditions.visibilityOfElementLocated(
                By.cssSelector("#uu-dai form input[name='email']")));
    }

    private WebElement layNutDangKy() {
        return wait.until(ExpectedConditions.elementToBeClickable(
                By.cssSelector("#uu-dai form button[type='submit']")));
    }

    private String choVaLayToast() {
        WebElement toastEl = driver.findElement(By.id("toast"));
        wait.until(d -> {
            String cls = toastEl.getAttribute("class");
            String txt = (String) js.executeScript("return (arguments[0].textContent || '').trim();", toastEl);
            return cls != null && cls.contains("show") && !txt.isEmpty();
        });
        return ((String) js.executeScript("return (arguments[0].textContent || '').trim();", toastEl)).trim();
    }

    // TC-027: Dang ky email hop le
    @Test(priority = 31, description = "TC31 Dang ky email hop le")
    public void TC31_dangKyEmailHopLe() {
        moTrangChu();
        cuonDenUuDai();

        WebElement input = layInputEmail();
        input.clear();
        input.sendKeys(EMAIL_HOP_LE);
        layNutDangKy().click();

        String toastText = choVaLayToast();
        // Neu da cau hinh SMTP thanh cong se ra "Đăng ký thành công...", neu SMTP loi se ra "Đã lưu đăng ký..."
        Assert.assertTrue(
                toastText.equals("Đăng ký thành công! Mã giảm giá 10% đã được gửi đến Gmail của bạn.")
                        || toastText.equals("Đã lưu đăng ký nhưng gửi Gmail chưa thành công. Bạn hãy thử đăng ký lại."),
                "Toast khong nhu mong doi: " + toastText);

        wait.until(d -> !d.getCurrentUrl().contains("uudai="));
        Assert.assertFalse(driver.getCurrentUrl().contains("uudai="),
                "Tham so ?uudai phai duoc xoa khoi URL. URL hien tai: " + driver.getCurrentUrl());
    }

    // TC-028: De trong email
    @Test(priority = 32, description = "TC32 De trong email")
    public void TC32_deTrongEmail() {
        moTrangChu();
        cuonDenUuDai();

        String urlTruoc = driver.getCurrentUrl();
        WebElement input = layInputEmail();
        input.clear();
        layNutDangKy().click();

        Boolean valid = (Boolean) js.executeScript("return arguments[0].checkValidity();", input);
        String msg = (String) js.executeScript("return arguments[0].validationMessage;", input);

        Assert.assertFalse(Boolean.TRUE.equals(valid), "O email trong phai bi chan boi HTML5 validation");
        Assert.assertNotNull(msg);
        Assert.assertFalse(msg.trim().isEmpty(), "Phai co thong bao nhac dien o bat buoc");
        Assert.assertEquals(driver.getCurrentUrl(), urlTruoc, "Khong duoc gui form khi de trong email");
    }

    // TC-029: Email sai dinh dang ("abc")
    @Test(priority = 33, description = "TC33 Email sai dinh dang")
    public void TC33_emailSaiDinhDang() {
        moTrangChu();
        cuonDenUuDai();

        String urlTruoc = driver.getCurrentUrl();
        WebElement input = layInputEmail();
        input.clear();
        input.sendKeys("abc");
        layNutDangKy().click();

        Boolean valid = (Boolean) js.executeScript("return arguments[0].checkValidity();", input);
        String msg = (String) js.executeScript("return arguments[0].validationMessage;", input);

        Assert.assertFalse(Boolean.TRUE.equals(valid), "Email 'abc' phai bi chan boi type=email");
        Assert.assertNotNull(msg);
        Assert.assertFalse(msg.trim().isEmpty(), "Phai co thong bao nhac email khong hop le");
        Assert.assertEquals(driver.getCurrentUrl(), urlTruoc, "Khong duoc gui form khi email sai dinh dang");
    }

    // TC-030: Gioi han do dai email (maxlength=255)
    @Test(priority = 34, description = "TC34 Gioi han do dai email")
    public void TC34_gioiHanDoDaiEmail() {
        moTrangChu();
        cuonDenUuDai();

        WebElement input = layInputEmail();
        Assert.assertEquals(input.getAttribute("maxlength"), "255");

        String chuoi300 = "a".repeat(288) + "@gmail.com";
        js.executeScript(
                "arguments[0].value = '';" +
                "arguments[0].focus();" +
                "document.execCommand('insertText', false, arguments[1]);",
                input, chuoi300);

        String giaTriThucTe = input.getAttribute("value");
        Assert.assertEquals(giaTriThucTe.length(), 255,
                "O nhap chi duoc nhan toi da 255 ky tu. Thuc te: " + giaTriThucTe.length());
    }

    // BUG-035: Email da dang ky van duoc phep dang ky lai
    @Test(priority = 35, description = "TC35 Kiem tra khong cho dang ky lai email cu")
    public void TC35_emailDaDangKyTruocDo() {
        moTrangChu();
        cuonDenUuDai();

        // Email phải tồn tại trong DB và email_da_gui = 1
        String emailCu = "tester_da_dang_ky@gmail.com";

        WebElement input = layInputEmail();
        input.clear();
        input.sendKeys(emailCu);

        layNutDangKy().click();

        String toastText = choVaLayToast();

        // Mong đợi hệ thống từ chối email đã đăng ký
        Assert.assertEquals(
                toastText,
                "Gmail này đã đăng ký nhận ưu đãi và email đã được gửi trước đó.",
                "BUG-035: He thong van cho phep dang ky lai email da ton tai!"
        );
    }

    // TC-032: Luu duoc nhung gui mail loi (?uudai=mailerror)
    @Test(priority = 36, description = "TC36 Luu duoc nhung gui mail loi")
    public void TC36_luuDuocNhungGuiMailLoi() {
        driver.get(BASE_URL + "?uudai=mailerror#uu-dai");
        wait.until(ExpectedConditions.presenceOfElementLocated(By.tagName("body")));

        String toastText = choVaLayToast();
        Assert.assertEquals(
                toastText,
                "Đã lưu đăng ký nhưng gửi Gmail chưa thành công. Bạn hãy thử đăng ký lại.");
    }

    // TC-033: Thong bao email khong hop le tu server (?uudai=invalid) va ?uudai=xyz khong hien toast
    @Test(priority = 37, description = "TC37 Thong bao email khong hop le tu server")
    public void TC37_thongBaoEmailKhongHopLeTuServer() throws InterruptedException {
        driver.get(BASE_URL + "?uudai=invalid#uu-dai");
        wait.until(ExpectedConditions.presenceOfElementLocated(By.tagName("body")));

        String toastText = choVaLayToast();
        Assert.assertEquals(
                toastText,
                "Địa chỉ Gmail không hợp lệ. Vui lòng kiểm tra lại.");

        driver.get(BASE_URL + "?uudai=xyz#uu-dai");
        wait.until(ExpectedConditions.presenceOfElementLocated(By.tagName("body")));
        Thread.sleep(600);

        WebElement toastEl = driver.findElement(By.id("toast"));
        String cls = toastEl.getAttribute("class");
        Assert.assertFalse(cls != null && cls.contains("show"),
                "Gia tri la ?uudai=xyz khong duoc hien toast");
    }

    // TC-034: Dang ky uu dai duoc luu vao DB
    @Test(priority = 38, description = "TC38 Dang ky uu dai duoc luu vao DB")
    public void TC38_dangKyUuDaiDuocLuuVaoDB() {
        moTrangChu();
        cuonDenUuDai();

        WebElement input = layInputEmail();
        input.clear();
        input.sendKeys(EMAIL_LUU_DB);
        layNutDangKy().click();

        String toastText = choVaLayToast();
        Assert.assertTrue(
                toastText.contains("Đăng ký thành công") || toastText.contains("gửi Gmail chưa thành công"),
                "Ket qua dang ky khong nhu mong doi: " + toastText);
    }
}
