import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

public class CalculatorTest_1fcaf9d9ba27c41d {

    @Test
    public void testAddPositiveNumbers() {
        Calculator calculator = new Calculator();
        assertEquals(5, calculator.add(2, 3));
    }

    @Test
    public void testAddNegativeNumbers() {
        Calculator calculator = new Calculator();
        assertEquals(-5, calculator.add(-2, -3));
    }

    @Test
    public void testAddMixedNumbers() {
        Calculator calculator = new Calculator();
        assertEquals(-1, calculator.add(-2, 3));
    }

    @Test
    public void testAddWithZero() {
        Calculator calculator = new Calculator();
        assertEquals(5, calculator.add(0, 5));
        assertEquals(5, calculator.add(5, 0));
    }

    // Simple Calculator class for testing
    static class Calculator {
        public int add(int a, int b) {
            return a + b;
        }
    }
}
