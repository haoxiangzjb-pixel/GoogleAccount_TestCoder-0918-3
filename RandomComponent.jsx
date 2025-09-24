import React from 'react';

const RandomComponent = ({ name = 'World' }) => {
  return <h1>Hello, {name}!</h1>;
};

export default RandomComponent;