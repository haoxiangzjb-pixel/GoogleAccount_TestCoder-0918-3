// This file was generated with a Fibonacci sequence function.
// The sequence is calculated up to n terms.

function generateFibonacci(n) {
  if (n <= 0) {
    console.log("Please enter a positive integer.");
    return [];
  } else if (n === 1) {
    console.log("Fibonacci sequence up to 1 term:");
    console.log([0]);
    return [0];
  } else if (n === 2) {
    console.log("Fibonacci sequence up to 2 terms:");
    console.log([0, 1]);
    return [0, 1];
  }

  const sequence = [0, 1];
  for (let i = 2; i < n; i++) {
    const nextTerm = sequence[i - 1] + sequence[i - 2];
    sequence.push(nextTerm);
  }

  console.log(`Fibonacci sequence up to ${n} terms:`);
  console.log(sequence);
  return sequence;
}

// Example usage:
// generateFibonacci(10);