package com.selenium;

import java.time.Duration;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.chrome.ChromeDriver;
import org.testng.annotations.AfterMethod;
import org.testng.annotations.BeforeMethod;
import org.testng.annotations.Test;

public class question1_dynamiclocator{
    WebDriver driver;
    @BeforeMethod
    public void setup() {
        driver = new ChromeDriver();
        driver.manage().window().maximize();
        driver.manage().timeouts().implicitlyWait(Duration.ofSeconds(10));
    }
    @Test
    public void testDynamicLoginButton() {
        driver.get("https://www.saucedemo.com/");
                driver.findElement(By.xpath("//input[contains(@id, 'user-name')]")).sendKeys("standard_user");
        driver.findElement(By.xpath("//input[contains(@id, 'password')]")).sendKeys("secret_sauce");
        
        WebElement loginButton = driver.findElement(By.xpath("//input[starts-with(@id, 'login-')]"));
        loginButton.click();
        System.out.println("Login button clicked successfully using Dynamic XPath!");
    }
    @AfterMethod
    public void tearDown() {
        if (driver != null) {
            driver.quit();
        }
    }
}