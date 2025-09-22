import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import Counter from './Counter';

describe('Counter Component', () => {
  test('renders counter with initial count', () => {
    render(&lt;Counter initialCount={5} /&gt;);
    
    const counterElement = screen.getByText(/Counter: 5/i);
    expect(counterElement).toBeInTheDocument();
  });

  test('increments count when increment button is clicked', () => {
    render(&lt;Counter /&gt;);
    
    const incrementButton = screen.getByTestId('increment-button');
    fireEvent.click(incrementButton);
    
    const counterElement = screen.getByText(/Counter: 1/i);
    expect(counterElement).toBeInTheDocument();
  });

  test('decrements count when decrement button is clicked', () => {
    render(&lt;Counter /&gt;);
    
    const decrementButton = screen.getByTestId('decrement-button');
    fireEvent.click(decrementButton);
    
    const counterElement = screen.getByText(/Counter: -1/i);
    expect(counterElement).toBeInTheDocument();
  });

  test('resets count when reset button is clicked', () => {
    render(&lt;Counter initialCount={3} /&gt;);
    
    // First increment the count
    const incrementButton = screen.getByTestId('increment-button');
    fireEvent.click(incrementButton);
    
    // Then reset it
    const resetButton = screen.getByTestId('reset-button');
    fireEvent.click(resetButton);
    
    const counterElement = screen.getByText(/Counter: 3/i);
    expect(counterElement).toBeInTheDocument();
  });
});