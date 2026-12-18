package com.selenium;

import java.time.Duration;
import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.chrome.ChromeDriver;
import org.openqa.selenium.edge.EdgeDriver;
import org.openqa.selenium.firefox.FirefoxDriver;
import org.testng.Assert;
import org.testng.annotations.AfterMethod;
import org.testng.annotations.BeforeMethod;
import org.testng.annotations.Parameters;
import org.testng.annotations.Test;
public class q9_crossbrowser {
    WebDriver dr;
    @BeforeMethod
    @Parameters("browser")
    public void setUp(String browser) {
        switch (browser.toLowerCase()) {
            case "chrome":
                dr = new ChromeDriver();
                break;
            case "firefox":
                dr = new FirefoxDriver();
                break;
            case "edge":
                dr = new EdgeDriver();
                break;
            default:
                throw new IllegalArgumentException("Unsupported browser: " + browser);
        }
        dr.manage().window().maximize();
        dr.manage().timeouts().implicitlyWait(Duration.ofSeconds(10));
        dr.get("https://www.saucedemo.com/");
    }
    @Test
    @Parameters("browser")
    public void testLoginAcrossBrowsers(String browser) {
        dr.findElement(By.id("user-name")).sendKeys("standard_user");
        dr.findElement(By.id("password")).sendKeys("secret_sauce");
        dr.findElement(By.id("login-button")).click();

        Assert.assertTrue(dr.getCurrentUrl().contains("inventory.html"), "Login failed on " + browser);
        System.out.println("PASS on " + browser + " | Thread ID: " + Thread.currentThread().getId());
    }
    @AfterMethod
    public void tearDown() {
        if (dr!= null) {
            dr.quit();
        }
    }
}