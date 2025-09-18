import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.BeforeEach;
import static org.junit.jupiter.api.Assertions.*;

public class CalculatorRNNPwuexTlTest {
    
    private Calculator calculator;
    
    @BeforeEach
    void setUp() {
        calculator = new Calculator();
    }
    
    @Test
    void testAddTwoPositiveNumbers() {
        assertEquals(5, calculator.add(2, 3));
    }
    
    @Test
    void testAddNegativeAndPositiveNumber() {
        assertEquals(1, calculator.add(-2, 3));
    }
    
    @Test
    void testAddTwoNegativeNumbers() {
        assertEquals(-5, calculator.add(-2, -3));
    }
    
    @Test
    void testAddZero() {
        assertEquals(3, calculator.add(3, 0));
        assertEquals(3, calculator.add(0, 3));
    }
}