package com.selenium;

import java.time.Duration;
import org.openqa.selenium.By;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.chrome.ChromeDriver;
import org.testng.Assert;
import org.testng.annotations.AfterMethod;
import org.testng.annotations.BeforeMethod;
import org.testng.annotations.Test;

public class q10_self{
    WebDriver dr;
    @BeforeMethod
    public void setUp() {
        dr = new ChromeDriver();
        dr.manage().window().maximize();
        dr.manage().timeouts().implicitlyWait(Duration.ofSeconds(3));
        dr.get("https://www.saucedemo.com/");
    }
    public WebElement findElementWithHealing(String elementName, By primary, By... fallbacks) {
        try {
            return dr.findElement(primary);
        } catch (NoSuchElementException e) {
            System.out.println("[WARN] Primary locator failed for '" + elementName + "': " + primary);
            for (By backup : fallbacks) {
                try {
                    WebElement el = dr.findElement(backup);
                    System.out.println("[HEALED] '" + elementName + "' found using fallback: " + backup);
                    return el;
                } catch (NoSuchElementException ignored) {
    
                }
            }
            throw new NoSuchElementException("Self-healing failed! No locator worked for: " + elementName);
        }
    }
    @Test
    public void testSelfHealingLogin() {
        WebElement userBox = findElementWithHealing(
            "Username",
            By.id("old-broken-user-id"),
            By.name("user-name"),
            By.cssSelector("input[placeholder='Username']"));
        userBox.sendKeys("standard_user");
        WebElement passBox = findElementWithHealing(
            "Password",
            By.id("old-broken-pass-id"),
            By.name("password"),
            By.xpath("//input[@type='password']"));
        passBox.sendKeys("secret_sauce");

        WebElement loginBtn = findElementWithHealing(
            "Login Button",
            By.id("old-broken-login-btn"),
            By.name("login-button"),
            By.cssSelector("input[type='submit']"));
        loginBtn.click();
        Assert.assertTrue(dr.getCurrentUrl().contains("inventory.html"), "Login failed!");
        System.out.println("[PASS] Login succeeded using Self-Healing Framework!");
    }
    @AfterMethod
    public void tearDown() {
        if (dr != null) {
            dr.quit();
        }
    }
}