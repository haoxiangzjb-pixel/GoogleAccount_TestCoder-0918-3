const { add } = require('../src/utils');

describe('Utils', function() {
  describe('add', function() {
    it('should add two positive numbers', function() {
      const result = add(2, 3);
      if (result !== 5) {
        throw new Error(`Expected 5, got ${result}`);
      }
    });

    it('should add two negative numbers', function() {
      const result = add(-2, -3);
      if (result !== -5) {
        throw new Error(`Expected -5, got ${result}`);
      }
    });

    it('should add a positive and a negative number', function() {
      const result = add(5, -3);
      if (result !== 2) {
        throw new Error(`Expected 2, got ${result}`);
      }
    });

    it('should throw an error if the first argument is not a number', function() {
      let errorThrown = false;
      try {
        add('2', 3);
      } catch (e) {
        errorThrown = e.message === 'Both arguments must be numbers';
      }
      if (!errorThrown) {
        throw new Error('Expected error was not thrown');
      }
    });

    it('should throw an error if the second argument is not a number', function() {
      let errorThrown = false;
      try {
        add(2, '3');
      } catch (e) {
        errorThrown = e.message === 'Both arguments must be numbers';
      }
      if (!errorThrown) {
        throw new Error('Expected error was not thrown');
      }
    });
  });
});