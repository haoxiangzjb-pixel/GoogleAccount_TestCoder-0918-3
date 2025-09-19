import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import Button from './ButtonComponent';

describe('Button Component', () => {
  test('renders button with correct text', () => {
    const buttonText = 'Click me';
    render(<Button>{buttonText}</Button>);
    
    const buttonElement = screen.getByText(buttonText);
    expect(buttonElement).toBeInTheDocument();
  });

  test('calls onClick handler when clicked', () => {
    const handleClick = jest.fn();
    const buttonText = 'Click me';
    
    render(<Button onClick={handleClick}>{buttonText}</Button>);
    
    const buttonElement = screen.getByText(buttonText);
    fireEvent.click(buttonElement);
    
    expect(handleClick).toHaveBeenCalledTimes(1);
  });

  test('is disabled when disabled prop is true', () => {
    const buttonText = 'Click me';
    render(<Button disabled={true}>{buttonText}</Button>);
    
    const buttonElement = screen.getByText(buttonText);
    expect(buttonElement).toBeDisabled();
  });

  test('is not disabled when disabled prop is false', () => {
    const buttonText = 'Click me';
    render(<Button disabled={false}>{buttonText}</Button>);
    
    const buttonElement = screen.getByText(buttonText);
    expect(buttonElement).not.toBeDisabled();
  });
});