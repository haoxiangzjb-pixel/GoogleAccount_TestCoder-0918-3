public class Test_MjtOVU5y {
    public static void main(String[] args) {
        Calculator calculator = new Calculator();
        
        System.out.println("Running Calculator add method tests...");
        
        // Test positive numbers
        assertEqual(5, calculator.add(2, 3), "Test positive numbers");
        
        // Test negative numbers
        assertEqual(-1, calculator.add(-2, 1), "Test negative numbers");
        
        // Test zero
        assertEqual(4, calculator.add(4, 0), "Test adding zero");
        assertEqual(0, calculator.add(0, 0), "Test zero + zero");
        
        // Test negative + negative
        assertEqual(-8, calculator.add(-3, -5), "Test negative + negative");
        
        System.out.println("All tests passed!");
    }
    
    private static void assertEqual(int expected, int actual, String message) {
        if (expected != actual) {
            System.err.println("FAIL: " + message + " - Expected: " + expected + ", Actual: " + actual);
            System.exit(1);
        } else {
            System.out.println("PASS: " + message);
        }
    }
}
