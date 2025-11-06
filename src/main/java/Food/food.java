package Food;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.edge.EdgeDriver;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.Select;
import org.openqa.selenium.support.ui.WebDriverWait;

import java.time.Duration;
import java.util.List;

public class food {

    public static void main(String[] args) throws InterruptedException {

        System.out.println("Hello Food Planner");
        System.setProperty("webdriver.edge.driver", "D:\\5th sem\\selinium2\\msedgedriver.exe");
        WebDriver driver = new EdgeDriver();

        driver.manage().window().maximize();
        driver.get("http://localhost:8080/CustomFoodPlanner/login");

        System.out.println("Page Title: " + driver.getTitle());
        System.out.println("Page Source Length: " + driver.getPageSource().length());

        // ====== Explicit Wait ======
        WebDriverWait wait = new WebDriverWait(driver, Duration.ofSeconds(10));

        // ====== Web Elements ======
        WebElement emailInput = wait.until(ExpectedConditions.visibilityOfElementLocated(By.id("emailInput")));
        WebElement passwordInput = driver.findElement(By.id("passwordInput"));
        WebElement roleSelect = driver.findElement(By.id("roleSelect"));
        WebElement rememberMe = driver.findElement(By.id("rememberMe"));
        WebElement loginBtn = driver.findElement(By.id("loginBtn"));
        WebElement resetBtn = driver.findElement(By.id("resetBtn"));

        // Interact with elements
        emailInput.clear();
        emailInput.sendKeys("user@example.com");
        passwordInput.sendKeys("user123");

        Select role = new Select(roleSelect);
        role.selectByVisibleText("User");

        rememberMe.click();
        System.out.println("Remember Me Selected: " + rememberMe.isSelected());

        System.out.println("Login Button Text: " + loginBtn.getText());
        System.out.println("Login Heading: " + driver.findElement(By.id("loginHeading")).getText());

        // Reset and re-enter form data
        resetBtn.click();
        Thread.sleep(1000);

        emailInput.sendKeys("user@example.com");
        passwordInput.sendKeys("user123");
        role.selectByVisibleText("User");

        loginBtn.click();
        Thread.sleep(2000);

        // ====== Click register safely ======
        WebElement registerLink = wait.until(ExpectedConditions.elementToBeClickable(By.id("registerLink")));
        registerLink.click();
        Thread.sleep(2000);

        // Find multiple inputs
        List<WebElement> allInputs = driver.findElements(By.tagName("input"));
        System.out.println("Total input fields: " + allInputs.size());

        driver.quit();
    }
}
