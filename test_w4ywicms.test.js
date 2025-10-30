import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import SampleComponent from './SampleComponent';

describe('SampleComponent', () => {
  test('renders the component with the correct name', () => {
    const mockOnClick = jest.fn();
    const testName = 'John';

    render(<SampleComponent name={testName} onClick={mockOnClick} />);

    expect(screen.getByText(`Hello, ${testName}!`)).toBeInTheDocument();
    expect(screen.getByText('Click me')).toBeInTheDocument();
  });

  test('calls onClick handler when button is clicked', () => {
    const mockOnClick = jest.fn();
    const testName = 'Jane';

    render(<SampleComponent name={testName} onClick={mockOnClick} />);

    const button = screen.getByText('Click me');
    fireEvent.click(button);

    expect(mockOnClick).toHaveBeenCalledTimes(1);
  });

  test('displays different names correctly', () => {
    const mockOnClick = jest.fn();
    const names = ['Alice', 'Bob', 'Charlie'];

    names.forEach((name) => {
      const { unmount } = render(<SampleComponent name={name} onClick={mockOnClick} />);
      expect(screen.getByText(`Hello, ${name}!`)).toBeInTheDocument();
      unmount(); // Clean up between tests
    });
  });
});