package com.selenium;

import java.util.List;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.chrome.ChromeDriver;

public class q5_webtable{
    public static void main(String[] args) {
        WebDriver dr=new ChromeDriver();
        dr.manage().window().maximize();
        try {
            String html="data:text/html,"
                + "<table id='txTable' border='1'>"
                + "<thead><tr><th>Customer ID</th><th>Customer Name</th><th>Transaction ID</th><th>Amount</th><th>Status</th></tr></thead>"
                + "<tbody>"
                + "<tr><td>C101</td><td>Arun</td><td>T1001</td><td>5000</td><td>Success</td></tr>"
                + "<tr><td>C102</td><td>Priya</td><td>T1002</td><td>3000</td><td>Pending</td></tr>"
                + "<tr><td>C103</td><td>Kumar</td><td>T1003</td><td>7500</td><td>Success</td></tr>"
                + "</tbody></table>";

            dr.get(html);

            List<WebElement> rows = dr.findElements(By.xpath("//table[@id='txTable']/tbody/tr"));
            List<WebElement> cols = dr.findElements(By.xpath("//table[@id='txTable']/thead/tr/th"));
            System.out.println("Total Rows: " + rows.size() + ", Total Columns: " + cols.size());

            String Id="C102";
            String amt = dr.findElement(By.xpath("//td[text()='" + Id + "']/following-sibling::td[3]")).getText();
            String status = dr.findElement(By.xpath("//td[text()='" + Id + "']/following-sibling::td[4]")).getText();
            System.out.println("Direct Lookup -> " + Id + " | Amount: " + amt + " | Status: " + status);

            for (int i=1;i<=rows.size();i++) {
                String rowText = "";
                for (int j=1;j<=cols.size();j++) {
                    String cell = dr.findElement(By.xpath("//table[@id='txTable']/tbody/tr[" + i + "]/td[" + j + "]")).getText();
                    rowText = rowText + cell + " | ";
                }
                System.out.println("Row "+i+":"+rowText);

                String id = dr.findElement(By.xpath("//table[@id='txTable']/tbody/tr[" + i + "]/td[1]")).getText();
                if (id.equals(Id)) {
                    String st = dr.findElement(By.xpath("//table[@id='txTable']/tbody/tr[" + i + "]/td[5]")).getText().trim();
                    if (st.equalsIgnoreCase("Success")) {
                        System.out.println("Validation Passed: "+Id+" transaction is Success.");
                    } else {
                        System.out.println("Validation Failed: "+Id+" transaction status is "+st);
                    }
                }
            }
        } finally {
            dr.quit();
        }
    }
}