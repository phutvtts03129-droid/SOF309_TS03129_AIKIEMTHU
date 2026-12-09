package testutil;

import org.openqa.selenium.chrome.ChromeOptions;

public class ChromeFactory {

    public static boolean isHeadless() {
        return Boolean.parseBoolean(System.getProperty("headless", "false"))
                || System.getenv("CI") != null;
    }

    public static ChromeOptions apply(ChromeOptions options) {
        ChromeOptions o = (options != null) ? options : new ChromeOptions();
        o.addArguments("--no-sandbox", "--disable-dev-shm-usage", "--window-size=1920,1080");
        if (isHeadless()) {
            o.addArguments("--headless=new");
        }
        return o;
    }
}
