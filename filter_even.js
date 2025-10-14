// Function to filter even numbers from an array
function filterEvenNumbers(inputArray) {
  if (!Array.isArray(inputArray)) {
    throw new Error("Input must be an array.");
  }
  return inputArray.filter(num => typeof num === 'number' && num % 2 === 0);
}

// Function to save data to a file with a random name
function saveToFile(data) {
  const fs = require('fs');
  const os = require('os');
  const path = require('path');

  // Generate a random filename using process ID and random number
  const randomFileName = `output_${process.pid}_${Math.floor(Math.random() * 10000)}.txt`;
  const filePath = path.join(os.tmpdir(), randomFileName);

  // Convert data to string, handling potential non-string data
  const dataToWrite = Array.isArray(data) ? data.join(', ') : String(data);

  // Write the data to the file
  fs.writeFileSync(filePath, dataToWrite);
  console.log(`Data saved to ${filePath}`);
  return filePath;
}

// Example usage:
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const evenNumbers = filterEvenNumbers(numbers);
console.log("Original array:", numbers);
console.log("Filtered even numbers:", evenNumbers);

const savedFilePath = saveToFile(evenNumbers);
console.log("File path returned:", savedFilePath);
