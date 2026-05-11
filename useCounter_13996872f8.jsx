import { useState } from 'react';

/**
 * 一个自定义 Hook，用于管理计数器的状态
 * @param {number} initialValue - 初始值，默认为 0
 * @returns {[number, function, function]} 返回当前计数值、增加函数和减少函数
 */
function useCounter(initialValue = 0) {
  const [count, setCount] = useState(initialValue);

  const increment = () => {
    setCount(prevCount => prevCount + 1);
  };

  const decrement = () => {
    setCount(prevCount => prevCount - 1);
  };

  return [count, increment, decrement];
}

export default useCounter;
