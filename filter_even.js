// Function to filter even numbers from an array
function filterEvenNumbers(inputArray) {
  if (!Array.isArray(inputArray)) {
    throw new Error("Input must be an array.");
  }
  return inputArray.filter(num => {
    // Check if the element is a number and is even
    if (typeof num !== 'number' || !Number.isInteger(num)) {
      console.warn(`Skipping non-integer value: ${num}`);
      return false;
    }
    return num % 2 === 0;
  });
}

// Function to save data to a file with a random name
function saveToFile(data, prefix = 'output') {
  const fs = require('fs');
  const path = require('path');

  // Generate a random filename
  const randomSuffix = Math.random().toString(36).substring(2, 10);
  const fileName = `${prefix}_${randomSuffix}.txt`;
  const filePath = path.join(__dirname, fileName);

  // Convert data to string and write to file
  const dataString = data.join(', ');
  fs.writeFileSync(filePath, dataString);

  console.log(`Data saved to file: ${filePath}`);
  return filePath;
}

// Example usage:
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
const evenNumbers = filterEvenNumbers(numbers);
console.log("Original array:", numbers);
console.log("Filtered even numbers:", evenNumbers);

const savedFilePath = saveToFile(evenNumbers, 'even_numbers');
console.log('The filtered even numbers have been saved to a file.');