import { v4 as uuidv4 } from 'uuid';

function fibonacciSequence(n) {
  if (n <= 0) {
    return [];
  } else if (n === 1) {
    return [0];
  } else if (n === 2) {
    return [0, 1];
  }

  const sequence = [0, 1];
  for (let i = 2; i < n; i++) {
    const next = sequence[i - 1] + sequence[i - 2];
    sequence.push(next);
  }
  return sequence;
}

const numTerms = 10; // Example: generate first 10 terms
const fibSeq = fibonacciSequence(numTerms);
console.log(`Fibonacci sequence up to ${numTerms} terms:`, fibSeq);

// Generate a random filename
const randomFileName = `/workspace/fibonacci_${uuidv4()}.js`;

// Write the function to the random file
const fs = await import('fs');
const functionCode = `
function fibonacciSequence(n) {
  if (n <= 0) {
    return [];
  } else if (n === 1) {
    return [0];
  } else if (n === 2) {
    return [0, 1];
  }

  const sequence = [0, 1];
  for (let i = 2; i < n; i++) {
    const next = sequence[i - 1] + sequence[i - 2];
    sequence.push(next);
  }
  return sequence;
}

// Example usage:
// const sequence = fibonacciSequence(10);
// console.log(sequence);
`;

fs.writeFileSync(randomFileName, functionCode);
console.log(`Function saved to ${randomFileName}`);