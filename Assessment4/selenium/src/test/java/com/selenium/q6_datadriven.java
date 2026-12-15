package com.selenium;
import java.time.Duration;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.chrome.ChromeDriver;
import org.testng.Assert;
import org.testng.annotations.AfterMethod;
import org.testng.annotations.BeforeMethod;
import org.testng.annotations.DataProvider;
import org.testng.annotations.Test;

public class q6_datadriven {
    ThreadLocal<WebDriver> tldr = new ThreadLocal<>();
    public WebDriver getDriver() {
        return tldr.get();
    }
    @BeforeMethod
    public void setup() {
        WebDriver dr = new ChromeDriver();
        dr.manage().window().maximize();
        dr.manage().timeouts().implicitlyWait(Duration.ofSeconds(10));
        tldr.set(dr);
    }
    @DataProvider(name = "loginData", parallel = true)
    public Object[][] getLoginData() {
        return new Object[][] {
            { "standard_user", "secret_sauce", "success" },
            { "locked_out_user", "secret_sauce", "locked" },
            { "invalid_user", "wrong_pass", "invalid" }
        };
    }

    @Test(dataProvider = "loginData", priority = 1)
    public void testLogin(String user, String pass, String expected) {
        WebDriver dr = getDriver();
        dr.get("https://www.saucedemo.com/");

        dr.findElement(By.id("user-name")).sendKeys(user);
        dr.findElement(By.id("password")).sendKeys(pass);
        dr.findElement(By.id("login-button")).click();

        if (expected.equals("success")) {
            Assert.assertTrue(dr.getCurrentUrl().contains("inventory.html"), "Valid login failed!");
        } else {
            String err = dr.findElement(By.cssSelector("h3[data-test='error']")).getText();
            Assert.assertTrue(err.contains("Epic sadface"), "Error message missing for invalid login!");
        }
        System.out.println("Tested user: " + user + " | Thread ID: " + Thread.currentThread().getId());
    }

    @Test(priority = 2, dependsOnMethods = "testLogin", invocationCount = 2)
    public void verifyHomePageLoad() {
        getDriver().get("https://www.saucedemo.com/");
        Assert.assertEquals(getDriver().getTitle(), "Swag Labs");
    }

    @AfterMethod
    public void tearDown() {
        if (getDriver() != null) {
            getDriver().quit();
            tldr.remove();
        }
    }
}