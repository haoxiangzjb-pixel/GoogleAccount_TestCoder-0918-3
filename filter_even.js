// Function to filter even numbers from an array
function filterEvenNumbers(inputArray) {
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
