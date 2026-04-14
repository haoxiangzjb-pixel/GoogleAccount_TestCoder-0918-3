import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

/**
 * JUnit test class for the Calculator add method.
 */
public class CalculatorTest_f67019ed {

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
        assertEquals(-1, calculator.add(2, -3));
    }

    @Test
    void testAddWithZero() {
        Calculator calculator = new Calculator();
        assertEquals(5, calculator.add(5, 0));
        assertEquals(5, calculator.add(0, 5));
    }

    @Test
    void testAddLargeNumbers() {
        Calculator calculator = new Calculator();
        assertEquals(2000000000L, calculator.add(1000000000, 1000000000));
    }
}
