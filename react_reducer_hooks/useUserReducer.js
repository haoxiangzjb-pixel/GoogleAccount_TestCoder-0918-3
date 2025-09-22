import { useReducer, useEffect } from 'react';

// 定义 reducer 函数，用于指定状态如何响应不同的动作
const userReducer = (state, action) => {
  switch (action.type) {
    case 'SET_NAME':
      return {
        ...state,
        name: action.payload,
      };
    case 'SET_EMAIL':
      return {
        ...state,
        email: action.payload,
      };
    case 'RESET':
      return {
        name: '',
        email: '',
      };
    default:
      throw new Error(`Unhandled action type: ${action.type}`);
  }
};

/**
 * A custom React hook that manages user information (name and email) using useReducer.
 * @param {Object} initialUser - The initial user object with name and email properties.
 * @returns {Object} - An object containing the current user state and dispatch functions.
 */
const useUserReducer = (initialUser = { name: '', email: '' }) => {
  const [state, dispatch] = useReducer(userReducer, initialUser);

  // 可以在这里添加副作用，例如将用户信息保存到 localStorage
  // useEffect(() => {
  //   localStorage.setItem('user', JSON.stringify(state));
  // }, [state]);

  // 封装 dispatch 调用，提供更简洁的 API
  const setName = (name) => {
    dispatch({ type: 'SET_NAME', payload: name });
  };

  const setEmail = (email) => {
    dispatch({ type: 'SET_EMAIL', payload: email });
  };

  const resetUser = () => {
    dispatch({ type: 'RESET' });
  };

  return {
    user: state,
    setName,
    setEmail,
    resetUser,
  };
};

export default useUserReducer;