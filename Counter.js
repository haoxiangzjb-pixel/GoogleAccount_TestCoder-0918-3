import React, { useState } from 'react';

const Counter = ({ initialCount = 0 }) => {
  const [count, setCount] = useState(initialCount);

  const increment = () => {
    setCount(count + 1);
  };

  const decrement = () => {
    setCount(count - 1);
  };

  const reset = () => {
    setCount(initialCount);
  };

  return (
    &lt;div data-testid="counter-component"&gt;
      &lt;h2&gt;Counter: {count}&lt;/h2&gt;
      &lt;button onClick={increment} data-testid="increment-button"&gt;+&lt;/button&gt;
      &lt;button onClick={decrement} data-testid="decrement-button"&gt;-&lt;/button&gt;
      &lt;button onClick={reset} data-testid="reset-button"&gt;Reset&lt;/button&gt;
    &lt;/div&gt;
  );
};

export default Counter;