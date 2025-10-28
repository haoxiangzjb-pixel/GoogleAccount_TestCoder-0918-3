// Function to filter even numbers from an array
function filterEvenNumbers(arr) {
    if (!Array.isArray(arr)) {
        throw new Error('Input must be an array');
    }
    
    return arr.filter(num => {
        if (typeof num !== 'number' || !Number.isInteger(num)) {
            throw new Error('Array must contain only integers');
        }
        return num % 2 === 0;
    });
}

// Function to save filtered even numbers to a randomly named file
function saveEvenNumbersToFile(arr, prefix = 'even_numbers') {
    const evenNumbers = filterEvenNumbers(arr);
    
    // Generate random filename
    const randomSuffix = Math.random().toString(36).substring(2, 10);
    const fileName = `${prefix}_${randomSuffix}.json`;
    
    // Convert to JSON and save to file
    const fs = require('fs');
    const data = JSON.stringify(evenNumbers, null, 2);
    
    fs.writeFileSync(fileName, data);
    
    console.log(`Filtered even numbers saved to: ${fileName}`);
    console.log('Even numbers:', evenNumbers);
    
    return fileName;
}

// Example usage
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
const savedFileName = saveEvenNumbersToFile(numbers);

module.exports = { filterEvenNumbers, saveEvenNumbersToFile };