import { useState } from 'react';

// A custom hook that manages a list of items with add and remove functionality.
const useList = (initialList = []) => {
  const [list, setList] = useState(initialList);

  const addItem = (item) => {
    setList((prevList) => [...prevList, item]);
  };

  const removeItem = (index) => {
    if (index >= 0 && index < list.length) {
      setList((prevList) => prevList.filter((_, i) => i !== index));
    }
  };

  return [list, addItem, removeItem];
};

export default useList;