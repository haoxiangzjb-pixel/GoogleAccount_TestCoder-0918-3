import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import Counter from './Counter';

describe('Counter Component', () => {
  test('renders with initial count', () => {
    render(<Counter initialCount={5} />);
    expect(screen.getByText('Counter: 5')).toBeInTheDocument();
  });

  test('increments count when + button is clicked', () => {
    render(<Counter />);
    const incrementButton = screen.getByText('+');
    fireEvent.click(incrementButton);
    expect(screen.getByText('Counter: 1')).toBeInTheDocument();
  });

  test('decrements count when - button is clicked', () => {
    render(<Counter />);
    const decrementButton = screen.getByText('-');
    fireEvent.click(decrementButton);
    expect(screen.getByText('Counter: -1')).toBeInTheDocument();
  });

  test('handles multiple clicks correctly', () => {
    render(<Counter initialCount={10} />);
    const incrementButton = screen.getByText('+');
    const decrementButton = screen.getByText('-');
    
    // Increment 3 times
    fireEvent.click(incrementButton);
    fireEvent.click(incrementButton);
    fireEvent.click(incrementButton);
    
    // Decrement 2 times
    fireEvent.click(decrementButton);
    fireEvent.click(decrementButton);
    
    expect(screen.getByText('Counter: 11')).toBeInTheDocument();
  });
});