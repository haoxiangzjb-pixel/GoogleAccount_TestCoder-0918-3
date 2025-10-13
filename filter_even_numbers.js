/**
 * Filters out even numbers from an array of integers.
 * @param {number[]} numbers - The input array of numbers.
 * @returns {number[]} A new array containing only the odd numbers.
 */
function filterOddNumbers(numbers) {
    if (!Array.isArray(numbers)) {
        throw new Error("Input must be an array.");
    }
    return numbers.filter(num => typeof num === 'number' && num % 2 !== 0);
}

module.exports = { filterOddNumbers };
