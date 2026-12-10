@AfterMethod(alwaysRun = true)
public void ghiLogKhiLoi(ITestResult result) {

    if (result.getStatus() != ITestResult.FAILURE || driver == null) {
        return;
    }

    try {
        System.out.println("[FAIL] " + result.getName() + " | URL = " + driver.getCurrentUrl());

        String text = bodyText();
        System.out.println("[FAIL] Body (cuoi): "
                + text.substring(Math.max(0, text.length() - 600)).replace("\n", " | "));

        for (WebElement e : driver.findElements(
                By.cssSelector(".error, .alert, .alert-danger, .msg, .success, [class*='err']"))) {
            System.out.println("[FAIL] Thong bao tren trang: " + e.getText());
        }

        File src = ((TakesScreenshot) driver).getScreenshotAs(OutputType.FILE);
        Path dir = Paths.get("target", "screenshots");
        Files.createDirectories(dir);
        Files.copy(src.toPath(), dir.resolve(result.getName() + ".png"),
                StandardCopyOption.REPLACE_EXISTING);
    } catch (Exception ignored) {
    }
}
