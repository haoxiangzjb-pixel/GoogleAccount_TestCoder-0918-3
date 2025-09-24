import React from 'react';
import { render, screen } from '@testing-library/react';
import '@testing-library/jest-dom';
import MyComponent from './MyComponent';

test('renders name prop', () => {
  render(<MyComponent name="Alice" />);
  expect(screen.getByText(/Hello, Alice!/i)).toBeInTheDocument();
});

test('renders list items', () => {
  const items = ['Apple', 'Banana', 'Cherry'];
  render(<MyComponent name="Bob" items={items} />);
  items.forEach(item => {
    expect(screen.getByText(item)).toBeInTheDocument();
  });
});

test('renders without items', () => {
  render(<MyComponent name="Charlie" />);
  // Expect the heading to be present
  expect(screen.getByText(/Hello, Charlie!/i)).toBeInTheDocument();
  // Expect no list items to be present
  expect(screen.queryByRole('listitem')).not.toBeInTheDocument();
});