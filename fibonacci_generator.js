/**
 * Generates the Fibonacci sequence up to n terms
 * @param {number} n - The number of terms to generate
 * @returns {Array} - Array containing the Fibonacci sequence
 */
function fibonacci(n) {
    // Handle edge cases
    if (n <= 0) return [];
    if (n === 1) return [0];
    if (n === 2) return [0, 1];
    
    // Initialize the sequence with the first two terms
    const sequence = [0, 1];
    
    // Generate the remaining terms
    for (let i = 2; i < n; i++) {
        const nextTerm = sequence[i - 1] + sequence[i - 2];
        sequence.push(nextTerm);
    }
    
    return sequence;
}

// Example usage:
console.log("First 10 Fibonacci numbers:", fibonacci(10));

// Export the function for use in other modules
module.exports = fibonacci;