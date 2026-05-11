import { useState } from 'react';

/**
 * 自定义 Hook: useToggle
 * 用于管理布尔值的切换状态
 * 
 * @param {boolean} initialValue - 初始值，默认为 false
 * @returns {[boolean, function]} - 返回当前状态和切换函数
 */
function useToggle(initialValue = false) {
  const [value, setValue] = useState(initialValue);

  const toggle = () => {
    setValue(prevValue => !prevValue);
  };

  return [value, toggle];
}

export default useToggle;
