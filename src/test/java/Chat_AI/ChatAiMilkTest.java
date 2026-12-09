package Chat_AI;

import java.time.Duration;
import java.util.List;

import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.Keys;
import org.openqa.selenium.StaleElementReferenceException;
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
 * F21 - Chat AI - tro ly Milk (TC-181 -> TC-187).
 */
public class ChatAiMilkTest {

    private WebDriver driver;
    private WebDriverWait wait;
    private JavascriptExecutor js;

    private static final String BASE_URL =
            System.getProperty("baseUrl", "http://localhost:8080/Restauren");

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

    private void moTrangChu() {
        driver.get(BASE_URL + "/trang-chu");
        wait.until(ExpectedConditions.visibilityOfElementLocated(By.id("aiBot")));
        wait.until(ExpectedConditions.presenceOfElementLocated(By.id("aiPanel")));
        wait.until(ExpectedConditions.presenceOfElementLocated(By.id("aiMsgs")));
        wait.until(ExpectedConditions.presenceOfElementLocated(By.id("aiText")));
    }

    private WebElement find(String css) {
        return driver.findElement(By.cssSelector(css));
    }

    private boolean isPanelOpen() {
        String cls = find("#aiChat").getAttribute("class");
        return cls != null && cls.contains("open");
    }

    private void moKhungChat() {
        if (!isPanelOpen()) {
            WebElement bot = find("#aiBot");
            try {
                bot.click();
            } catch (Exception e) {
                js.executeScript("arguments[0].click();", bot);
            }
        }
        wait.until(d -> isPanelOpen());
        wait.until(d -> "false".equals(find("#aiPanel").getAttribute("aria-hidden")));
    }

    private void dongKhungChat() {
        if (isPanelOpen()) {
            WebElement closeBtn = find("#aiClose");
            try {
                closeBtn.click();
            } catch (Exception e) {
                js.executeScript("arguments[0].click();", closeBtn);
            }
        }
        wait.until(d -> !isPanelOpen());
    }

    private int soTinNhanBot() {
        return driver.findElements(By.cssSelector("#aiMsgs .ai-row:not(.user) .ai-m.bot")).size();
    }

    private int soTinNhanUser() {
        return driver.findElements(By.cssSelector("#aiMsgs .ai-row.user .ai-m.user")).size();
    }

    // =====================================================
    // F21 - CHAT AI - TRO LY MILK (TC-181 -> TC-187)
    // =====================================================

    // TC-181: Hien thi nhan vat Milk
    @Test(priority = 18)
    public void TC18_HienThiNhanVatMilk() {
        moTrangChu();

        WebElement bot = find("#aiBot");
        Assert.assertTrue(bot.isDisplayed(), "Nhan vat Milk phai hien thi o goc man hinh");

        moKhungChat();
        String headerText = find("#aiPanel header").getText();
        Assert.assertTrue(headerText.contains("Milk"), "Header phai co ten Milk");
        Assert.assertTrue(headerText.contains("Trợ lý Nông Sản Xanh, đang online"),
                "Header phai hien thi trang thai dang online");
    }

    // TC-182: Cac cau goi y nhanh
    @Test(priority = 19)
    public void TC19_CacCauGoiYNhan() {
        moTrangChu();
        moKhungChat();

        List<WebElement> chips = driver.findElements(By.cssSelector("#aiChips button"));
        Assert.assertEquals(chips.size(), 4, "Phai co 4 chip goi y nhanh");

        int userCountBefore = soTinNhanUser();
        WebElement targetChip = null;
        for (WebElement c : chips) {
            if (c.getText().contains("Phí giao hàng tính thế nào?")) {
                targetChip = c;
                break;
            }
        }
        Assert.assertNotNull(targetChip, "Khong thay chip 'Phí giao hàng tính thế nào?'");

        targetChip.click();

        wait.until(d -> soTinNhanUser() > userCountBefore);
        String lastUserMsg = driver.findElements(By.cssSelector("#aiMsgs .ai-row.user .ai-m.user"))
                .get(soTinNhanUser() - 1).getText().trim();
        Assert.assertTrue(lastUserMsg.contains("Phí giao hàng tính thế nào?"),
                "Cau hoi tu chip phai hien trong khung chat. Thuc te: " + lastUserMsg);
    }

    // TC-183: Gui tin nhan va nhan tra loi
    @Test(priority = 20)
    public void TC20_GuiTinNhanVaNhanTraLoi() {
        moTrangChu();
        moKhungChat();

        int botCountBefore = soTinNhanBot();
        int userCountBefore = soTinNhanUser();
        String question = "Gợi ý thực đơn cho 4 người";

        WebElement input = find("#aiText");
        input.clear();
        input.sendKeys(question);
        find("#aiSend").click();

        wait.until(d -> soTinNhanUser() > userCountBefore);
        String lastUser = driver.findElements(By.cssSelector("#aiMsgs .ai-row.user .ai-m.user"))
                .get(soTinNhanUser() - 1).getText().trim();
        Assert.assertEquals(lastUser, question, "Tin nhan nguoi dung phai hien thi ben phai");

        // Kiem tra co chi bao dang tra loi truoc khi nhan cau tra loi hoan chinh
        wait.until(d -> {
            List<WebElement> bots = d.findElements(By.cssSelector("#aiMsgs .ai-row:not(.user) .ai-m.bot"));
            if (bots.size() <= botCountBefore) return false;
            int lastIdx = bots.size() - 1;
            return !d.findElements(By.cssSelector("#aiMsgs .ai-row:not(.user) .ai-m.bot .ai-typing")).isEmpty()
                    || !bots.get(lastIdx).getText().trim().isEmpty();
        });

        // Cho bot tra loi xong
        new WebDriverWait(driver, Duration.ofSeconds(35))
                .ignoring(StaleElementReferenceException.class)
                .until(d -> {
                    List<WebElement> bots = d.findElements(By.cssSelector("#aiMsgs .ai-row:not(.user) .ai-m.bot"));
                    if (bots.size() <= botCountBefore) return false;
                    int lastIdx = bots.size() - 1;
                    boolean hasTyping = !bots.get(lastIdx).findElements(By.cssSelector(".ai-typing")).isEmpty();
                    String text = bots.get(lastIdx).getText().trim();
                    return !hasTyping && !text.isEmpty();
                });
    }

    // TC-184: Phim Enter va Shift+Enter
    @Test(priority = 21)
    public void TC21_PhimEnterVaShiftEnter() {
        moTrangChu();
        moKhungChat();

        int userCountBefore = soTinNhanUser();
        WebElement input = find("#aiText");
        input.clear();

        // 1. Shift+Enter xuong dong, khong gui ngay
        input.sendKeys("Dòng 1");
        input.sendKeys(Keys.chord(Keys.SHIFT, Keys.ENTER));
        input.sendKeys("Dòng 2");

        Assert.assertEquals(soTinNhanUser(), userCountBefore,
                "Nhan Shift+Enter khong duoc gui tin nhan");
        Assert.assertTrue(input.getAttribute("value").contains("\n"),
                "Nhan Shift+Enter phai xuong dong trong o nhap");

        // Kiem tra chieu cao tu gian toi da ~110px
        for (int i = 0; i < 8; i++) {
            input.sendKeys(Keys.chord(Keys.SHIFT, Keys.ENTER));
            input.sendKeys("thêm dòng");
        }
        double heightPx = ((Number) js.executeScript(
                "return parseFloat(getComputedStyle(document.getElementById('aiText')).height);"
        )).doubleValue();
        Assert.assertTrue(heightPx <= 112.0,
                "O nhap phai tu gian toi da ~110px, hien tai: " + heightPx);

        // 2. Enter gui tin nhan
        input.sendKeys(Keys.ENTER);
        wait.until(d -> soTinNhanUser() > userCountBefore);
    }

    // TC-185: Mat ket noi khi chat
    @Test(priority = 22)
    public void TC22_MatKetNoiKhiChat() {
        moTrangChu();
        moKhungChat();

        // Gia lap mat ket noi toi /chat-ai de test loi mang khong can tat Tomcat
        js.executeScript(
                "window.__origFetchChat = window.fetch;"
                        + "window.fetch = function(url, opts){"
                        + "  var u = (typeof url === 'string') ? url : (url && url.url ? url.url : '');"
                        + "  if (u.indexOf('chat-ai') !== -1) {"
                        + "    return Promise.reject(new TypeError('Failed to fetch'));"
                        + "  }"
                        + "  return window.__origFetchChat.apply(this, arguments);"
                        + "};"
        );

        WebElement input = find("#aiText");
        input.clear();
        input.sendKeys("Test mất kết nối");
        find("#aiSend").click();

        String expectedErr = "Không kết nối được máy chủ. Bạn kiểm tra mạng rồi thử lại nhé.";
        wait.until(d -> d.getPageSource().contains(expectedErr)
                || d.findElement(By.id("aiMsgs")).getText().contains(expectedErr));

        Assert.assertTrue(find("#aiMsgs").getText().contains(expectedErr),
                "Phai hien thi dung thong bao mat ket noi");
        Assert.assertTrue(input.isEnabled(), "O nhap phai dung lai duoc sau khi loi");

        // Khoi phuc fetch
        js.executeScript("if (window.__origFetchChat) window.fetch = window.__origFetchChat;");
    }

    // TC-186: Cuoc tro chuyen moi
    @Test(priority = 23)
    public void TC23_CuocTroChuyenMoi() {
        moTrangChu();
        moKhungChat();

        // Gui 1 tin de tao lich su
        List<WebElement> chips = driver.findElements(By.cssSelector("#aiChips button"));
        if (!chips.isEmpty()) {
            chips.get(0).click();
            wait.until(d -> soTinNhanUser() >= 1);
        }

        find("#aiClear").click();

        wait.until(d -> soTinNhanUser() == 0);
        Assert.assertEquals(soTinNhanUser(), 0, "Lich su tin nhan nguoi dung phai bi xoa");
    }

    // TC-187: Dong khung chat
    @Test(priority = 24)
    public void TC24_DongKhungChat() {
        moTrangChu();
        moKhungChat();

        dongKhungChat();

        Assert.assertFalse(isPanelOpen(), "Khung chat phai dong");
        Assert.assertTrue(find("#aiBot").isDisplayed(),
                "Nhan vat Milk van phai con o goc man hinh sau khi dong khung chat");
    }
}
