const { addNumbers } = require('../addNumbers.js');

describe('addNumbers', function() {
  it('should add two positive numbers correctly', function() {
    const result = addNumbers(2, 3);
    expect(result).to.equal(5);
  });

  it('should add two negative numbers correctly', function() {
    const result = addNumbers(-2, -3);
    expect(result).to.equal(-5);
  });

  it('should add a positive and a negative number correctly', function() {
    const result = addNumbers(5, -3);
    expect(result).to.equal(2);
  });

  it('should throw an error if the first argument is not a number', function() {
    expect(() => addNumbers('2', 3)).to.throw('Both arguments must be numbers');
  });

  it('should throw an error if the second argument is not a number', function() {
    expect(() => addNumbers(2, '3')).to.throw('Both arguments must be numbers');
  });
});