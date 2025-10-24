// Simple test runner to verify the functionality without Mocha
const { calculateSum } = require('./calculateSum');

console.log('Testing calculateSum function...\n');

// Test case 1: Adding two positive numbers
try {
    const result1 = calculateSum(2, 3);
    const expected1 = 5;
    if (result1 === expected1) {
        console.log('✓ Test 1 passed: Adding two positive numbers');
    } else {
        console.log(`✗ Test 1 failed: Expected ${expected1}, but got ${result1}`);
    }
} catch (error) {
    console.log(`✗ Test 1 error: ${error.message}`);
}

// Test case 2: Adding a positive and a negative number
try {
    const result2 = calculateSum(5, -3);
    const expected2 = 2;
    if (result2 === expected2) {
        console.log('✓ Test 2 passed: Adding a positive and a negative number');
    } else {
        console.log(`✗ Test 2 failed: Expected ${expected2}, but got ${result2}`);
    }
} catch (error) {
    console.log(`✗ Test 2 error: ${error.message}`);
}

// Test case 3: Adding two negative numbers
try {
    const result3 = calculateSum(-4, -6);
    const expected3 = -10;
    if (result3 === expected3) {
        console.log('✓ Test 3 passed: Adding two negative numbers');
    } else {
        console.log(`✗ Test 3 failed: Expected ${expected3}, but got ${result3}`);
    }
} catch (error) {
    console.log(`✗ Test 3 error: ${error.message}`);
}

// Test case 4: Adding zero to a number
try {
    const result4 = calculateSum(7, 0);
    const expected4 = 7;
    if (result4 === expected4) {
        console.log('✓ Test 4 passed: Adding zero to a number');
    } else {
        console.log(`✗ Test 4 failed: Expected ${expected4}, but got ${result4}`);
    }
} catch (error) {
    console.log(`✗ Test 4 error: ${error.message}`);
}

// Test case 5: Adding decimal numbers
try {
    const result5 = calculateSum(2.5, 3.7);
    const expected5 = 6.2;
    // Using a small tolerance for floating point comparison
    if (Math.abs(result5 - expected5) < 0.0001) {
        console.log('✓ Test 5 passed: Adding decimal numbers');
    } else {
        console.log(`✗ Test 5 failed: Expected ${expected5}, but got ${result5}`);
    }
} catch (error) {
    console.log(`✗ Test 5 error: ${error.message}`);
}

console.log('\nAll tests completed!');