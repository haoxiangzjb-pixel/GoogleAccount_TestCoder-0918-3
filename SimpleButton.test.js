// This is a randomly generated test file name: SimpleButton.test.js
import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import '@testing-library/jest-dom';
import SimpleButton from './SimpleButton';

describe('SimpleButton Component', () => {
  test('renders the button with the correct label', () => {
    const label = 'Click Me';
    render(<SimpleButton label={label} />);
    expect(screen.getByText(label)).toBeInTheDocument();
  });

  test('calls the onClick handler when clicked', () => {
    const mockOnClick = jest.fn();
    const label = 'Test Button';
    render(<SimpleButton onClick={mockOnClick} label={label} />);
    
    const button = screen.getByText(label);
    fireEvent.click(button);
    
    expect(mockOnClick).toHaveBeenCalledTimes(1);
  });
});