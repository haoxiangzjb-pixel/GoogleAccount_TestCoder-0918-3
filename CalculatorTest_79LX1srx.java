import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.assertEquals;

public class CalculatorTest_79LX1srx {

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
    void testAddMixedSigns() {
        Calculator calculator = new Calculator();
        assertEquals(-1, calculator.add(-2, 3));
    }

    @Test
    void testAddWithZero() {
        Calculator calculator = new Calculator();
        assertEquals(5, calculator.add(5, 0));
    }

    @Test
    void testAddLargeNumbers() {
        Calculator calculator = new Calculator();
        assertEquals(2000000000L, calculator.add(1000000000, 1000000000));
    }
}
