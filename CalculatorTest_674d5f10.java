import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.assertEquals;

/**
 * JUnit test for Calculator add method.
 */
public class CalculatorTest_674d5f10 {

    /**
     * Simple calculator class with an add method for testing purposes.
     */
    static class Calculator {
        public int add(int a, int b) {
            return a + b;
        }
    }

    @Test
    void testAddPositiveNumbers() {
        Calculator calculator = new Calculator();
        assertEquals(5, calculator.add(2, 3));
    }

    @Test
    void testAddNegativeNumbers() {
        Calculator calculator = new Calculator();
        assertEquals(-5, calculator.add(-2, -3));
    }

    @Test
    void testAddMixedNumbers() {
        Calculator calculator = new Calculator();
        assertEquals(1, calculator.add(-2, 3));
    }

    @Test
    void testAddWithZero() {
        Calculator calculator = new Calculator();
        assertEquals(5, calculator.add(5, 0));
        assertEquals(5, calculator.add(0, 5));
    }
}
