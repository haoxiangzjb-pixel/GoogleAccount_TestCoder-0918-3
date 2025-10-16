import org.junit.Test;
import static org.junit.Assert.assertEquals;

public class CalculatorTest315189 {
    private Calculator calculator = new Calculator();

    @Test
    public void testAddPositiveNumbers() {
        assertEquals(5, calculator.add(2, 3));
    }

    @Test
    public void testAddNegativeNumbers() {
        assertEquals(-5, calculator.add(-2, -3));
    }

    @Test
    public void testAddPositiveAndNegativeNumber() {
        assertEquals(0, calculator.add(5, -5));
    }

    @Test
    public void testAddWithZero() {
        assertEquals(7, calculator.add(7, 0));
        assertEquals(7, calculator.add(0, 7));
    }
}