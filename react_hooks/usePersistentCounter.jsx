import { useState, useEffect } from 'react';

/**
 * A custom React hook that manages a counter state with persistence to localStorage.
 * @param {string} key - The key to use for storing the counter value in localStorage.
 * @param {number} initialValue - The initial value for the counter.
 * @returns {[number, function, function]} - An array containing the current count, an increment function, and a reset function.
 */
const usePersistentCounter = (key, initialValue = 0) => {
  const [count, setCount] = useState(() => {
    const savedValue = localStorage.getItem(key);
    return savedValue !== null ? parseInt(savedValue, 10) : initialValue;
  });

  useEffect(() => {
    localStorage.setItem(key, count.toString());
  }, [key, count]);

  const increment = () => setCount(count + 1);
  const reset = () => setCount(initialValue);

  return [count, increment, reset];
};

export default usePersistentCounter;