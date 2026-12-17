package com.selenium;

import java.time.Duration;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.chrome.ChromeDriver;
import org.testng.Assert;
import org.testng.annotations.AfterMethod;
import org.testng.annotations.BeforeMethod;
import org.testng.annotations.Listeners;
import org.testng.annotations.Test;

import com.selenium.listeners.Failure;

@Listeners(Failure.class)
public class q8_listener{
    public WebDriver dr;
    @BeforeMethod
    public void setUp() {
        dr = new ChromeDriver();
        dr.manage().window().maximize();
        dr.manage().timeouts().implicitlyWait(Duration.ofSeconds(5));
        dr.get("https://www.saucedemo.com/");
    }
    @Test
    public void testIntentionalFailureForScreenshot() {
        System.out.println("Running test to verify FailureListener...");
        dr.findElement(By.id("user-name")).sendKeys("standard_user");
        Assert.assertEquals(dr.getTitle(), "Wrong Title", "Title mismatch detected!");
    }
    @AfterMethod
    public void tearDown() {
        if (dr != null) {
            dr.quit();
        }
    }
}