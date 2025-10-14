import org.junit.Test;
import static org.junit.Assert.*;

public class TestCalculator_67890 {
    @Test
    public void testAdd() {
        Calculator calculator = new Calculator();
        int result = calculator.add(2, 3);
        assertEquals(5, result);
    }
}