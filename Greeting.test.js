import React from 'react';
import { render, screen } from '@testing-library/react';
import '@testing-library/jest-dom';
import Greeting from './Greeting';

describe('Greeting Component', () => {
  test('renders the component with the correct name', () => {
    const testName = 'John';
    render(<Greeting name={testName} />);

    expect(screen.getByText(`Hello, ${testName}!`)).toBeInTheDocument();
  });

  test('renders the component with an empty name', () => {
    render(<Greeting name="" />);

    expect(screen.getByText('Hello, !')).toBeInTheDocument();
  });
});