// This is a placeholder Jest test file for MyComponent.
// A real test would require the installed testing libraries.
import { render, screen } from '@testing-library/react';
import '@testing-library/jest-dom';
import MyComponent from './MyComponent';

test('renders MyComponent with default name', () => {
  render(<MyComponent />);
  const element = screen.getByText(/Hello, World!/i);
  expect(element).toBeInTheDocument();
});

test('renders MyComponent with custom name', () => {
  render(<MyComponent name="Alice" />);
  const element = screen.getByText(/Hello, Alice!/i);
  expect(element).toBeInTheDocument();
});