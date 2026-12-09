package ThanhToan_ChuyenKhoan;

import java.time.Duration;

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

import testutil.ChromeFactory;

/**
 * F20 - Thanh toan chuyen khoan QR SePay (TC167 -> TC175).
 *
 * Mac dinh TC169 va TC174 KHONG tao don that (chan submit de kiem tra du lieu).
 * Muon gui don that: them VM argument -DtaoDonThat=true
 */
public class ThanhToanQrSePayTest {

    private WebDriver driver;
    private WebDriverWait wait;
    private JavascriptExecutor js;

    private static final String BASE_URL =
            System.getProperty("baseUrl", "http://localhost:8080/Restauren");

    private static final boolean TAO_DON_THAT = Boolean.getBoolean("taoDonThat");

    private static final String TAI_KHOAN = "thanhtu99";
    private static final String MAT_KHAU = "123456";

    @BeforeClass
    public void setUp() {
        boolean isHeadless = Boolean.parseBoolean(System.getProperty("headless", "false"))
                || System.getenv("CI") != null;

        ChromeOptions options = new ChromeOptions();
        options.addArguments("--lang=vi-VN");
        if (!isHeadless) {
            options.addArguments("--start-maximized");
        }
        ChromeFactory.apply(options);

        driver = new ChromeDriver(options);
        if (!isHeadless) {
            driver.manage().window().maximize();
        }

        wait = new WebDriverWait(driver, Duration.ofSeconds(20));
        wait.ignoring(StaleElementReferenceException.class);
        js = (JavascriptExecutor) driver;

        System.out.println("===== BAT DAU TEST F20 - QR SEPAY =====");
        dangNhapKhachHang();
    }

    @AfterClass(alwaysRun = true)
    public void tearDown() {
        if (driver != null) {
            driver.quit();
        }
        System.out.println("===== KET THUC TEST F20 - QR SEPAY =====");
    }

    // =====================================================
    // HAM HO TRO
    // =====================================================

    private void open(String path) {
        driver.get(BASE_URL + path);
    }

    private void moTrangThanhToan(String query) {
        open("/thanh-toan" + query);
        waitVisible("#tenNhan");
        waitVisible("#map");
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

    private String textOf(String css) {
        return find(css).getText().trim();
    }

    private String attrOf(String css, String attr) {
        return find(css).getAttribute(attr);
    }

    private int parseVnd(String text) {
        int idx = text.indexOf('₫');
        String beforeDong = idx >= 0 ? text.substring(0, idx) : text;
        String digits = beforeDong.replaceAll("[^0-9]", "");
        return digits.isEmpty() ? 0 : Integer.parseInt(digits);
    }

    // Click vao .pay-card bao ngoai (vi input#banking co opacity:0)
    private void chonChuyenKhoan() {
        WebElement card = waitVisible(".pay-opt input#banking + .pay-card");
        js.executeScript("arguments[0].scrollIntoView({block:'center'});", card);
        try {
            card.click();
        } catch (Exception e) {
            js.executeScript("arguments[0].click();", card);
        }
        wait.until(d -> find("#bankBox").getAttribute("class").contains("show"));
    }

    // Click vao .pay-card cua COD
    private void chonCod() {
        WebElement card = waitVisible(".pay-opt input#cod + .pay-card");
        js.executeScript("arguments[0].scrollIntoView({block:'center'});", card);
        try {
            card.click();
        } catch (Exception e) {
            js.executeScript("arguments[0].click();", card);
        }
        wait.until(d -> !find("#bankBox").getAttribute("class").contains("show"));
    }

    // Dien day du thong tin nguoi nhan + chon vi tri tren ban do
    private void dienDayDuThongTinGiaoHang() {
        type("#tenNhan", "Võ Thanh Tú");
        type("#sdt", "0912345678");
        type("#ghiChu", "Giao giờ hành chính");

        WebElement map = waitVisible("#map");
        js.executeScript("arguments[0].scrollIntoView({block:'center'});", map);
        new Actions(driver).moveToElement(map, 110, 70).click().perform();

        wait.until(d -> !find("#viDo").getAttribute("value").isEmpty()
                && !find("#kinhDo").getAttribute("value").isEmpty());

        // Dien lai dia chi day du de dam bao khong bi trong neu reverseGeocode cham
        type("#diaChi", "123 Nguyễn Huệ, Phường Bến Nghé, Quận 1, TP.HCM");
    }

    private void hookCheckPaymentFetch(boolean traVeSuccess) {
        js.executeScript(
                "window.__checkPaymentCalls = 0;"
                        + "var origFetch = window.fetch;"
                        + "window.fetch = function(input, init){"
                        + "  var url = (typeof input === 'string') ? input : (input && input.url ? input.url : '');"
                        + "  if (url.indexOf('/api/check-payment') !== -1) {"
                        + "    window.__checkPaymentCalls++;"
                        + "    if (" + traVeSuccess + ") {"
                        + "      return Promise.resolve(new Response(JSON.stringify({status:'SUCCESS'}), {"
                        + "        status: 200, headers: {'Content-Type':'application/json'}"
                        + "      }));"
                        + "    }"
                        + "  }"
                        + "  return origFetch.apply(this, arguments);"
                        + "};"
        );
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
    // F20 - THANH TOAN CHUYEN KHOAN QR SEPAY (TC167 -> TC175)
    // =====================================================

    // TC167: Hien khung thong tin chuyen khoan
    @Test(priority = 167)
    public void TC167_HienKhungThongTinChuyenKhoan() {
        moTrangThanhToan("?id=1&soLuong=1");
        chonChuyenKhoan();

        Assert.assertTrue(textOf("#bkName").contains("MB Bank"), "Ngan hang phai la MB Bank");
        Assert.assertEquals(textOf("#bkAcc"), "0764558936", "STK phai la 0764558936");
        Assert.assertEquals(textOf("#bkOwner"), "VO THIEN PHUC", "Chu TK phai la VO THIEN PHUC");
        Assert.assertEquals(textOf("#bkAmt"), textOf("#sumTotal"), "So tien CK phai khop tong tien");
        Assert.assertFalse(textOf("#bkNote").equals("-"), "Noi dung CK phai duoc tao");
    }

    // TC168: Anh QR theo dung so tien
    @Test(priority = 168)
    public void TC168_AnhQrTheoDungSoTien() {
        moTrangThanhToan("?id=1&soLuong=1");
        chonChuyenKhoan();

        int soTien = parseVnd(textOf("#sumTotal"));
        String qrSrc = wait.until(d -> {
            String src = attrOf("#qrImg", "src");
            return (src != null && src.contains("qr.sepay.vn/img")) ? src : null;
        });

        Assert.assertTrue(qrSrc.contains("bank=MB"), "QR phai co bank=MB: " + qrSrc);
        Assert.assertTrue(qrSrc.contains("acc=0764558936"), "QR phai co acc=0764558936: " + qrSrc);
        Assert.assertTrue(qrSrc.contains("amount=" + soTien),
                "QR phai co amount=" + soTien + " nhung src la: " + qrSrc);
        Assert.assertTrue(qrSrc.contains("des="), "QR phai co noi dung des=: " + qrSrc);
    }

    // TC169: Doi so luong cap nhat QR
    @Test(priority = 169)
    public void TC169_DoiSoLuongCapNhatQr() {
        moTrangThanhToan("?id=1&soLuong=1");
        chonChuyenKhoan();

        safeClick("#qPlus");

        int tongMoi = parseVnd(textOf("#sumTotal"));
        int bkAmtMoi = parseVnd(textOf("#bkAmt"));
        String qrSrcMoi = attrOf("#qrImg", "src");
        String noteMoi = textOf("#bkNote");

        Assert.assertEquals(bkAmtMoi, tongMoi, "So tien trong khung CK phai cap nhat theo SL 2");
        Assert.assertTrue(qrSrcMoi.contains("amount=" + tongMoi),
                "Anh QR phai cap nhat amount=" + tongMoi + ", src=" + qrSrcMoi);
        Assert.assertTrue(noteMoi.contains("Mua 2 "),
                "Noi dung CK phai ghi 'Mua 2 ...', thuc te: " + noteMoi);
    }

    // TC170: Chuyen lai COD
    @Test(priority = 170)
    public void TC170_ChuyenLaiCod() {
        moTrangThanhToan("?id=1&soLuong=1");
        hookCheckPaymentFetch(false);
        chonChuyenKhoan();

        try {
            new WebDriverWait(driver, Duration.ofSeconds(4))
                    .until(d -> ((Number) js.executeScript("return window.__checkPaymentCalls || 0;")).intValue() >= 1);
        } catch (TimeoutException ignored) {
        }

        chonCod();

        long callsTaiThoiDiemChuyen = ((Number) js.executeScript(
                "return window.__checkPaymentCalls || 0;"
        )).longValue();

        try {
            Thread.sleep(3600);
        } catch (InterruptedException ignored) {
        }

        long callsSauDo = ((Number) js.executeScript(
                "return window.__checkPaymentCalls || 0;"
        )).longValue();

        Assert.assertFalse(find("#bankBox").getAttribute("class").contains("show"),
                "Khung chuyen khoan phai an khi chon lai COD");
        Assert.assertEquals(callsSauDo, callsTaiThoiDiemChuyen,
                "Chuyen lai COD phai dung kiem tra thanh toan dinh ky");
    }

    // TC171: Dinh dang noi dung chuyen khoan
    @Test(priority = 171)
    public void TC171_DinhDangNoiDungChuyenKhoan() {
        moTrangThanhToan("?id=1&soLuong=1");
        chonChuyenKhoan();

        String note = textOf("#bkNote");
        String tenSp = textOf(".item h6");
        int tongTien = parseVnd(textOf("#sumTotal"));

        Assert.assertTrue(note.matches("^DH\\d{5}\\s-\\sMua\\s1\\s.+\\s-\\s\\d+d$"),
                "Noi dung CK khong dung dinh dang 'DHxxxxx - Mua {SL} {ten SP} - {so tien}d'. Thuc te: " + note);
        Assert.assertTrue(note.contains("Mua 1 " + tenSp),
                "Noi dung CK phai chua 'Mua 1 " + tenSp + "', thuc te: " + note);
        Assert.assertTrue(note.endsWith("- " + tongTien + "d"),
                "Noi dung CK phai ket thuc bang '- " + tongTien + "d', thuc te: " + note);
    }

    // TC172: Ma don trong noi dung CK khop voi don luu trong he thong (BUG-03)
    @Test(priority = 172)
    public void TC172_MaDonTrongNoiDungCkKhopVoiDonLuu() {
        moTrangThanhToan("?id=1&soLuong=1");
        chonChuyenKhoan();

        String note = textOf("#bkNote");
        String maTrongQr = note.split("\\s-\\s")[0].trim();

        dienDayDuThongTinGiaoHang();

        if (!TAO_DON_THAT) {
            return;
        }

        safeClick("#btnOrder");
        waitVisible(".ok-card");
        String maDonThat = textOf(".ok-card .ma").replace("#", "").trim();

        Assert.assertEquals(maTrongQr, maDonThat,
                "BUG-03: Ma DH trong noi dung CK (" + maTrongQr + ") khac ma don he thong (" + maDonThat + ")");
    }

    // TC173: Thanh toan thanh cong tu chuyen trang
    @Test(priority = 173)
    public void TC173_ThanhToanThanhCongTuChuyenTrang() {
        moTrangThanhToan("?id=1&soLuong=1");
        hookCheckPaymentFetch(true);
        chonChuyenKhoan();

        wait.until(d -> {
            String t = d.findElement(By.id("toast")).getAttribute("textContent");
            return t != null && t.contains("Thanh toán thành công! Đang chuyển hướng...");
        });

        wait.until(d -> d.getCurrentUrl().contains("don-hang-cua-toi"));
        Assert.assertTrue(driver.getCurrentUrl().contains("don-hang-cua-toi"),
                "Phai chuyen sang /don-hang-cua-toi. URL: " + driver.getCurrentUrl());
    }

    // TC174: Chon chuyen khoan gui dung phuong thuc
    @Test(priority = 174)
    public void TC174_ChonChuyenKhoanGuiDungPhuongThuc() {
        moTrangThanhToan("?id=1&soLuong=1");
        chonChuyenKhoan();
        dienDayDuThongTinGiaoHang();

        if (!TAO_DON_THAT) {
            js.executeScript(
                    "window.__phuongThucGui = null;"
                            + "var f = document.getElementById('formThanhToan');"
                            + "f.addEventListener('submit', function(e){"
                            + "  var checked = f.querySelector('input[name=\"phuongThuc\"]:checked');"
                            + "  window.__phuongThucGui = checked ? checked.value : null;"
                            + "  e.preventDefault();"
                            + "});"
            );
            safeClick("#btnOrder");
            wait.until(d -> js.executeScript("return window.__phuongThucGui;") != null);
            Assert.assertEquals(js.executeScript("return window.__phuongThucGui;"), "BANKING");
            return;
        }

        safeClick("#btnOrder");
        waitVisible(".ok-card");
    }

    // TC175: Chon chuyen khoan bat dau kiem tra thanh toan
    @Test(priority = 175)
    public void TC175_ChonChuyenKhoanBatDauKiemTraThanhToan() {
        moTrangThanhToan("?id=1&soLuong=1");
        hookCheckPaymentFetch(false);
        chonChuyenKhoan();

        wait.until(d -> ((Number) js.executeScript(
                "return window.__checkPaymentCalls || 0;"
        )).intValue() >= 1);

        chonCod();
        int countAfterStop = ((Number) js.executeScript(
                "return window.__checkPaymentCalls || 0;"
        )).intValue();

        try {
            Thread.sleep(3600);
        } catch (InterruptedException ignored) {
        }

        int countLater = ((Number) js.executeScript(
                "return window.__checkPaymentCalls || 0;"
        )).intValue();

        Assert.assertEquals(countLater, countAfterStop,
                "Sau khi chuyen lai COD thi khong duoc goi them /api/check-payment");
    }
}
