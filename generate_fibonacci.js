const { v4: uuidv4 } = require('uuid');

function fibonacci(n) {
  if (n <= 0) return [];
  if (n === 1) return [0];
  if (n === 2) return [0, 1];

  const sequence = [0, 1];
  for (let i = 2; i < n; i++) {
    sequence[i] = sequence[i - 1] + sequence[i - 2];
  }
  return sequence;
}

// Generate a random filename
const randomFileName = `/workspace/fibonacci_${uuidv4()}.js`;

// Content to be written to the random file
const fileContent = `
function fibonacci(n) {
  if (n <= 0) return [];
  if (n === 1) return [0];
  if (n === 2) return [0, 1];

  const sequence = [0, 1];
  for (let i = 2; i < n; i++) {
    sequence[i] = sequence[i - 1] + sequence[i - 2];
  }
  return sequence;
}

// Example usage:
console.log("First 10 terms of Fibonacci sequence:");
console.log(fibonacci(10));
`;

// Write the content to the randomly named file
const fs = require('fs');
fs.writeFileSync(randomFileName, fileContent.trim());

console.log("Fibonacci function generated and saved to " + randomFileName);
console.log("First 10 terms of Fibonacci sequence:");
console.log(fibonacci(10));
