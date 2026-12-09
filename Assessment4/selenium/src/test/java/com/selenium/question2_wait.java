package com.selenium;

import java.time.Duration;
import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.chrome.ChromeDriver;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

public class question2_wait{
    
    public static void main(String[] args) {
        WebDriver driver = new ChromeDriver();
        driver.manage().window().maximize();
        try {
            driver.get("https://the-internet.herokuapp.com/dynamic_loading/1");
            driver.findElement(By.cssSelector("#start button")).click();
            WebDriverWait wait = new WebDriverWait(driver, Duration.ofSeconds(15));

            WebElement msg = wait.until(ExpectedConditions.visibilityOfElementLocated(By.cssSelector("#finish h4")));
            String text = msg.getText();

            System.out.println("Loaded text:"+text);
            if (text.equals("Hello World!")) {
                System.out.println("Test Passed: Account details loaded successfully!");
            }
        } 
        finally {
            driver.quit();
        }
    }
}