import org.junit.Test;
import static org.junit.Assert.assertEquals;

public class CalculatorAddTest_6fb92472 {
    
    @Test
    public void testAdd() {
        Calculator calculator = new Calculator();
        
        // Test positive numbers
        assertEquals(5, calculator.add(2, 3));
        
        // Test negative numbers
        assertEquals(-1, calculator.add(-2, 1));
        
        // Test zero
        assertEquals(5, calculator.add(5, 0));
        assertEquals(7, calculator.add(0, 7));
        
        // Test negative + positive
        assertEquals(0, calculator.add(-3, 3));
    }
}