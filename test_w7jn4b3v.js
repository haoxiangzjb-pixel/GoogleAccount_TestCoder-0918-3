const assert = require('assert');
const addNumbers = require('./addNumbers');

describe('addNumbers Function', function() {
    describe('should correctly add two numbers', function() {
        it('should return 5 when adding 2 and 3', function() {
            const result = addNumbers(2, 3);
            assert.strictEqual(result, 5);
        });

        it('should return 0 when adding 0 and 0', function() {
            const result = addNumbers(0, 0);
            assert.strictEqual(result, 0);
        });

        it('should return -1 when adding -3 and 2', function() {
            const result = addNumbers(-3, 2);
            assert.strictEqual(result, -1);
        });

        it('should return 10.5 when adding 6.2 and 4.3', function() {
            const result = addNumbers(6.2, 4.3);
            assert.strictEqual(result, 10.5);
        });
    });

    describe('should handle edge cases', function() {
        it('should return Infinity when adding Infinity and a number', function() {
            const result = addNumbers(Infinity, 5);
            assert.strictEqual(result, Infinity);
        });

        it('should return NaN when adding NaN and a number', function() {
            const result = addNumbers(NaN, 5);
            assert.ok(Number.isNaN(result));
        });
    });
});