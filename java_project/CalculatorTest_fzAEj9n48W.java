import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

public class CalculatorTest_fzAEj9n48W {
    
    // Simple Calculator class for testing
    static class Calculator {
        public int add(int a, int b) {
            return a + b;
        }
    }
    
    @Test
    public void testAdd() {
        Calculator calc = new Calculator();
        
        // Test positive numbers
        assertEquals(5, calc.add(2, 3));
        
        // Test negative numbers
        assertEquals(-5, calc.add(-2, -3));
        
        // Test mixed positive and negative
        assertEquals(1, calc.add(5, -4));
        
        // Test zero
        assertEquals(7, calc.add(7, 0));
        assertEquals(0, calc.add(0, 0));
    }
}