const { expect } = require('chai');

// The function to be tested
function add(a, b) {
  return a + b;
}

// Mocha test suite
describe('Addition Function', () => {
  it('should add two positive numbers correctly', () => {
    const result = add(2, 3);
    expect(result).to.equal(5);
  });

  it('should add a positive and a negative number correctly', () => {
    const result = add(5, -2);
    expect(result).to.equal(3);
  });

  it('should add two negative numbers correctly', () => {
    const result = add(-1, -1);
    expect(result).to.equal(-2);
  });
});