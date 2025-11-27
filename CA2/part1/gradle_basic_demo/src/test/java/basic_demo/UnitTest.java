package basic_demo;

import org.junit.Assert;
import org.junit.Test;

public class UnitTest {
    @Test
    public void SimpleTest(){
        App app = new App();
        String greeting = app.getGreeting();
        Assert.assertEquals("\nWelcome to \"Multi-User Chat Application\"!\n",greeting);
    }
}
