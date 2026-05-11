import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

public class CalculatorTest_xH4uBq93 {

    @Test
    public void testAdd_TwoPositiveNumbers() {
        Calculator calculator = new Calculator();
        assertEquals(5, calculator.add(2, 3), "2 + 3 should equal 5");
    }

    @Test
    public void testAdd_TwoNegativeNumbers() {
        Calculator calculator = new Calculator();
        assertEquals(-5, calculator.add(-2, -3), "-2 + -3 should equal -5");
    }

    @Test
    public void testAdd_PositiveAndNegativeNumbers() {
        Calculator calculator = new Calculator();
        assertEquals(-1, calculator.add(2, -3), "2 + -3 should equal -1");
    }

    @Test
    public void testAdd_WithZero() {
        Calculator calculator = new Calculator();
        assertEquals(5, calculator.add(5, 0), "5 + 0 should equal 5");
    }

    @Test
    public void testAdd_LargeNumbers() {
        Calculator calculator = new Calculator();
        assertEquals(2000000000L, calculator.add(1000000000, 1000000000), "1000000000 + 1000000000 should equal 2000000000");
    }
}
