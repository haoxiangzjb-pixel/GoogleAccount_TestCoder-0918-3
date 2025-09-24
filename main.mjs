import { filterEvenNumbers } from './save_filtered_even.mjs';
import { v4 as uuidv4 } from 'uuid';
import fs from 'fs';

// Example usage:
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 'a', 11, 12.5, 14];
const evenNums = filterEvenNumbers(numbers);
console.log("Original array:", numbers);
console.log("Filtered even numbers:", evenNums);

// Generate a random filename using UUID
const randomFileName = `/workspace/even_numbers_${uuidv4()}.json`;

// Save the result to the randomly named file
fs.writeFileSync(randomFileName, JSON.stringify(evenNums, null, 2));
console.log(`Filtered even numbers saved to ${randomFileName}`);
