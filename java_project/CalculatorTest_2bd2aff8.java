import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

public class CalculatorTest {

    @Test
    public void testAdd() {
        Calculator calculator = new Calculator();
        
        // Test positive numbers
        assertEquals(5, calculator.add(2, 3), "2 + 3 should equal 5");
        
        // Test negative numbers
        assertEquals(-5, calculator.add(-2, -3), "-2 + -3 should equal -5");
        
        // Test mixed positive and negative
        assertEquals(1, calculator.add(3, -2), "3 + (-2) should equal 1");
        
        // Test zero
        assertEquals(3, calculator.add(3, 0), "3 + 0 should equal 3");
        assertEquals(3, calculator.add(0, 3), "0 + 3 should equal 3");
        
        // Test large numbers
        assertEquals(200000, calculator.add(100000, 100000), "100000 + 100000 should equal 200000");
    }
}