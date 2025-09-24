import { v4 as uuidv4 } from 'uuid';

/**
 * Filters an array to return only even numbers.
 * @param {Array} inputArray - The array to filter.
 * @returns {Array} A new array containing only the even numbers from the input.
 */
export function filterEvenNumbers(inputArray) {
  // Check if the input is an array
  if (!Array.isArray(inputArray)) {
    throw new Error('Input must be an array.');
  }

  // Filter the array to include only even numbers
  const evenNumbers = inputArray.filter(num => {
    // Check if each element is a number
    if (typeof num !== 'number' || isNaN(num)) {
      console.warn(`Skipping non-numeric value: ${num}`);
      return false;
    }
    // Return true if the number is even
    return num % 2 === 0;
  });

  return evenNumbers;
}

// Example usage:
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 'a', 11, 12.5, 14];
const evenNums = filterEvenNumbers(numbers);
console.log("Original array:", numbers);
console.log("Filtered even numbers:", evenNums);

// Generate a random filename using UUID
const randomFileName = `/workspace/even_numbers_${uuidv4()}.json`;

// Save the result to the randomly named file
import fs from 'fs';
fs.writeFileSync(randomFileName, JSON.stringify(evenNums, null, 2));
console.log(`Filtered even numbers saved to ${randomFileName}`);
