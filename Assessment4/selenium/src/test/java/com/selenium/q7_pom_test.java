package com.selenium;

import org.testng.Assert;
import org.testng.annotations.Test;

import com.selenium.pom.BaseTest;
import com.selenium.pom.LoginPage;
import com.selenium.pom.OrderPage;

public class q7_pom_test extends BaseTest {

    @Test
    public void testEndToEndOrder() {
        LoginPage loginPage = new LoginPage(driver);
        loginPage.login("standard_user", "secret_sauce");

        OrderPage orderPage = new OrderPage(driver);
        String confirmationMessage = orderPage.completeOrder("Kaviyarasu", "V", "639001");

        System.out.println("Order Status: " + confirmationMessage);
        Assert.assertEquals(confirmationMessage, "Thank you for your order!");
    }
}
