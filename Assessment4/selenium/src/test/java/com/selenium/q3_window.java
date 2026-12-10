package com.selenium;

import java.time.Duration;
import java.util.Set;

import org.openqa.selenium.Alert;
import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.chrome.ChromeDriver;

public class q3_window {
    public static void main(String[] args) {
        WebDriver dr= new ChromeDriver();
        dr.manage().window().maximize();
        dr.manage().timeouts().implicitlyWait(Duration.ofSeconds(10));
        try {
            dr.get("https://the-internet.herokuapp.com/windows");
            String parentWin = dr.getWindowHandle();
            dr.findElement(By.linkText("Click Here")).click();
            Set<String> allWin= dr.getWindowHandles();
            for (String win : allWin) {
                if (!win.equals(parentWin)) {
                    dr.switchTo().window(win);
                    break;
                }
            }
            System.out.println("Child Window Title: " + dr.getTitle());
            dr.get("https://the-internet.herokuapp.com/iframe");
            dr.switchTo().frame("mce_0_ifr");

            String custText = dr.findElement(By.cssSelector("#tinymce p")).getText();
            System.out.println("Info inside Frame: " + custText);
            dr.switchTo().defaultContent();
            dr.get("https://the-internet.herokuapp.com/javascript_alerts");
            dr.findElement(By.xpath("//button[text()='Click for JS Confirm']")).click();
          
            Alert alert = dr.switchTo().alert();
            System.out.println("Alert Message: " + alert.getText());
            alert.accept();

            String result = dr.findElement(By.id("result")).getText();
            System.out.println("After Alert Action: " + result);
            dr.close();
            dr.switchTo().window(parentWin);
            System.out.println("Back to Parent Window: " + dr.getTitle());

        } finally {
            dr.quit();
        }
    }
}