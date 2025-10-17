/**
 * Filters even numbers from an array and saves them to a randomly named file
 * @param {number[]} array - The input array of numbers
 * @param {string} [directory="/workspace"] - Optional directory path to save the file
 * @returns {string} The path of the created file
 */
function filterEvenNumbersAndSave(array, directory = "/workspace") {
  // Validate input
  if (!Array.isArray(array)) {
    throw new Error("Input must be an array");
  }

  // Filter even numbers
  const evenNumbers = array.filter(num => typeof num === 'number' && num % 2 === 0);

  // Generate a random filename
  const randomFileName = `even_numbers_${Math.floor(Math.random() * 1000000)}.json`;
  const filePath = `${directory}/${randomFileName}`;

  // Convert the result to JSON string
  const jsonString = JSON.stringify(evenNumbers, null, 2);

  // Write to file using Node.js fs module
  const fs = require('fs');
  fs.writeFileSync(filePath, jsonString);

  console.log(`Filtered even numbers saved to: ${filePath}`);
  console.log(`Count of even numbers: ${evenNumbers.length}`);
  
  return filePath;
}

// Example usage:
// const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
// const savedFilePath = filterEvenNumbersAndSave(numbers);
// console.log("File saved at:", savedFilePath);

module.exports = { filterEvenNumbersAndSave };