const fs = require('fs');
// Import the filter function from the other file
const { filterEvenNumbers } = require('./filter_even_numbers');

const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const evenNumbers = filterEvenNumbers(numbers);

// Generate a random filename
const randomFileName = `./even_numbers_output_${Math.floor(Math.random() * 1000000)}.json`;

// Write the result to the random file
fs.writeFileSync(randomFileName, JSON.stringify(evenNumbers, null, 2));
console.log('Filtered even numbers saved to:', randomFileName);