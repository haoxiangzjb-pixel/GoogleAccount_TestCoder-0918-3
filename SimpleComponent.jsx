import React from 'react';

const SimpleComponent = ({ name = 'World' }) => {
  return <h1>Hello, {name}!</h1>;
};

export default SimpleComponent;