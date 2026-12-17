package com.selenium.listeners;
import java.io.File;
import java.nio.file.Files;
import java.nio.file.StandardCopyOption;
import java.text.SimpleDateFormat;
import java.util.Date;

import org.openqa.selenium.OutputType;
import org.openqa.selenium.TakesScreenshot;
import org.openqa.selenium.WebDriver;
import org.testng.ISuite;
import org.testng.ISuiteListener;
import org.testng.ITestListener;
import org.testng.ITestResult;

public class Failure implements ITestListener, ISuiteListener {
    public void onStart(ISuite suite) {
        System.out.println("=== SUITE STARTED: " + suite.getName() + " ===");
    }
    public void onFinish(ISuite suite) {
        System.out.println("=== SUITE FINISHED: " + suite.getName() + " ===");
    }
    public void onTestFailure(ITestResult result) {
        String testName = result.getName();
        String timeStamp = new SimpleDateFormat("yyyyMMdd_HHmmss").format(new Date());
        String reason = result.getThrowable() != null ? result.getThrowable().getMessage() : "Unknown Error";
        System.out.println("[FAILED] Test: " + testName);
        System.out.println("[TIME]   Timestamp: " + timeStamp);
        System.out.println("[REASON] Error: " + reason);
        try {
            Object testObj = result.getInstance();
            WebDriver dr = (WebDriver) testObj.getClass().getField("dr").get(testObj);
            if (dr != null) {
                File src = ((TakesScreenshot) dr).getScreenshotAs(OutputType.FILE);
                File folder = new File("screenshots");
                if (!folder.exists()) {
                    folder.mkdirs();
                }
                File dest = new File(folder, testName + "_" + timeStamp + ".png");
                Files.copy(src.toPath(), dest.toPath(), StandardCopyOption.REPLACE_EXISTING);
                System.out.println("[SCREENSHOT] Saved at: " + dest.getAbsolutePath());
            }
        } catch (Exception e) {
            System.out.println("[ERROR] Could not capture screenshot: " + e.getMessage());
        }
    }
}