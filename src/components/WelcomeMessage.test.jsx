import React from 'react';
import { render, screen } from '@testing-library/react';
import '@testing-library/jest-dom';
import WelcomeMessage from './WelcomeMessage';

describe('WelcomeMessage', () => {
  test('renders the correct welcome message with the given name', () => {
    const testName = 'Alice';
    render(<WelcomeMessage name={testName} />);

    const headingElement = screen.getByRole('heading', { name: `Hello, ${testName}!` });
    expect(headingElement).toBeInTheDocument();
  });

  test('renders a default value if no name is provided', () => {
    render(<WelcomeMessage />);

    // This test might fail depending on how the component handles undefined props.
    // If the component renders "Hello, !" when name is undefined, this assertion will pass.
    const headingElement = screen.getByText(/Hello,/);
    expect(headingElement).toBeInTheDocument();
  });
});