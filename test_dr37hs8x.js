const assert = require('assert');
const add = require('./add');

describe('Add Function', function() {
  describe('#add()', function() {
    it('should return 5 when adding 2 and 3', function() {
      assert.strictEqual(add(2, 3), 5);
    });

    it('should return 0 when adding 0 and 0', function() {
      assert.strictEqual(add(0, 0), 0);
    });

    it('should return -1 when adding -3 and 2', function() {
      assert.strictEqual(add(-3, 2), -1);
    });

    it('should return a positive number when adding two positive numbers', function() {
      assert(add(10, 20) > 0);
    });

    it('should return the correct result when adding decimal numbers', function() {
      assert.strictEqual(add(1.5, 2.5), 4);
    });
  });
});