import { useState } from 'react';

// 自定义Hook: useRandomNumber
// 功能: 返回一个随机数和一个重新生成随机数的函数
const useRandomNumber = (min = 0, max = 100) => {
  // 使用useState存储当前的随机数
  const [randomNumber, setRandomNumber] = useState(() => {
    // 初始化时生成一个随机数
    return Math.floor(Math.random() * (max - min + 1)) + min;
  });

  // 定义一个函数来更新随机数
  const generateRandomNumber = () => {
    setRandomNumber(Math.floor(Math.random() * (max - min + 1)) + min);
  };

  // 返回当前随机数和更新函数
  return [randomNumber, generateRandomNumber];
};

export default useRandomNumber;