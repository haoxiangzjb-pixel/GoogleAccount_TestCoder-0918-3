const { v4: uuidv4 } = require('uuid');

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

// Generate a random filename using uuid
const randomFileName = `/workspace/fibonacci_${uuidv4()}.js`;


// Content to be written to the new file
const fileContent = "// This file was generated with a Fibonacci sequence function.\n"
  + "// The sequence is calculated up to n terms.\n\n"
  + "function generateFibonacci(n) {\n"
  + "  if (n <= 0) {\n"
  + "    console.log(\"Please enter a positive integer.\");\n"
  + "    return [];\n"
  + "  } else if (n === 1) {\n"
  + "    console.log(\"Fibonacci sequence up to 1 term:\");\n"
  + "    console.log([0]);\n"
  + "    return [0];\n"
  + "  } else if (n === 2) {\n"
  + "    console.log(\"Fibonacci sequence up to 2 terms:\");\n"
  + "    console.log([0, 1]);\n"
  + "    return [0, 1];\n"
  + "  }\n\n"
  + "  const sequence = [0, 1];\n"
  + "  for (let i = 2; i < n; i++) {\n"
  + "    const nextTerm = sequence[i - 1] + sequence[i - 2];\n"
  + "    sequence.push(nextTerm);\n"
  + "  }\n\n"
  + "  console.log(`Fibonacci sequence up to ${n} terms:`);\n"
  + "  console.log(sequence);\n"
  + "  return sequence;\n"
  + "}\n\n"
  + "// Example usage:\n"
  + "// generateFibonacci(10);\n";

const fs = require('fs');
fs.writeFileSync(randomFileName, fileContent.trim());
console.log("JavaScript function saved to " + randomFileName);