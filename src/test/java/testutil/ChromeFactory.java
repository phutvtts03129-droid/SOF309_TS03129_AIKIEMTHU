package testutil;

import java.time.Duration;

import org.openqa.selenium.WebDriver;
import org.openqa.selenium.chrome.ChromeDriver;
import org.openqa.selenium.chrome.ChromeOptions;

public final class ChromeFactory {

    private ChromeFactory() {
    }

    public static boolean isHeadless() {
        return Boolean.parseBoolean(System.getProperty("headless", "false"))
                || System.getenv("CI") != null;
    }

    public static ChromeOptions apply(ChromeOptions options) {
        ChromeOptions o = (options != null) ? options : new ChromeOptions();
        o.addArguments(
                "--no-sandbox",
                "--disable-dev-shm-usage",
                "--disable-gpu",
                "--remote-allow-origins=*",
                "--window-size=1920,1080"
        );
        if (isHeadless()) {
            o.addArguments("--headless=new");
        }
        return o;
    }

    public static ChromeOptions createOptions() {
        ChromeOptions options = new ChromeOptions();
        options.addArguments("--lang=vi-VN");
        return apply(options);
    }

    public static WebDriver createDriver() {
        return createDriver(createOptions());
    }

    public static WebDriver createDriver(ChromeOptions options) {
        WebDriver driver = new ChromeDriver(apply(options));
        driver.manage().timeouts().pageLoadTimeout(Duration.ofSeconds(60));
        return driver;
    }
}
