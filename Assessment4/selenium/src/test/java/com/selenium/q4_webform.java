package com.selenium;

import java.io.File;
import java.time.Duration;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.chrome.ChromeDriver;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.Select;
import org.openqa.selenium.support.ui.WebDriverWait;
public class q4_webform{
    public static void main(String[] args){
        WebDriver dr= new ChromeDriver();
        dr.manage().window().maximize();
        WebDriverWait wait = new WebDriverWait(dr,Duration.ofSeconds(15));
        try {
            dr.get("https://the-internet.herokuapp.com/dropdown");
            WebElement drop=wait.until(ExpectedConditions.visibilityOfElementLocated(By.id("dropdown")));
            Select sel=new Select(drop);
            sel.selectByVisibleText("Option 1");
            System.out.println("Selected Dropdown Option: " + sel.getFirstSelectedOption().getText());
            dr.get("https://demoqa.com/automation-practice-form");

            JavascriptExecutor js=(JavascriptExecutor) dr;
            dr.findElement(By.id("firstName")).sendKeys("Kaviyarasu");
            dr.findElement(By.id("lastName")).sendKeys("Vellaiyan");
            dr.findElement(By.id("userNumber")).sendKeys("9876543210");
            WebElement male = dr.findElement(By.xpath("//label[text()='Male']"));

            js.executeScript("arguments[0].click();", male);
            WebElement check = wait.until(ExpectedConditions.elementToBeClickable(By.xpath("//label[text()='Sports']")));
            if (check.isEnabled() && !check.isSelected()) {
                js.executeScript("arguments[0].click();",check);
            }

            File f=new File("sample_certificate.txt");
            f.createNewFile();
            WebElement upload=dr.findElement(By.id("uploadPicture"));
            upload.sendKeys(f.getAbsolutePath());
            System.out.println("Uploaded File: " + f.getName());
            WebElement submit=dr.findElement(By.id("submit"));
            js.executeScript("arguments[0].click();", submit);
            WebElement modal=wait.until(ExpectedConditions.visibilityOfElementLocated(By.id("example-modal-sizes-title-lg")));
            if (modal.getText().contains("Thanks for submitting")) {
                System.out.println("Validation Passed: " + modal.getText());
            }
            f.delete();
        } catch(Exception e){
            e.printStackTrace();
        } 
        finally{
            dr.quit();
        }
    }
}