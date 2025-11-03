import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import '@testing-library/jest-dom';
import MyButton from './MyButton';

describe('MyButton Component', () => {
  test('renders button with children', () => {
    render(<MyButton>Click me</MyButton>);
    const button = screen.getByTestId('my-button');
    expect(button).toBeInTheDocument();
    expect(button).toHaveTextContent('Click me');
  });

  test('calls onClick handler when clicked', () => {
    const handleClick = jest.fn();
    render(<MyButton onClick={handleClick}>Click me</MyButton>);
    
    const button = screen.getByTestId('my-button');
    fireEvent.click(button);
    
    expect(handleClick).toHaveBeenCalledTimes(1);
  });

  test('is disabled when disabled prop is true', () => {
    render(<MyButton disabled={true}>Click me</MyButton>);
    const button = screen.getByTestId('my-button');
    expect(button).toBeDisabled();
  });

  test('is enabled when disabled prop is false', () => {
    render(<MyButton disabled={false}>Click me</MyButton>);
    const button = screen.getByTestId('my-button');
    expect(button).not.toBeDisabled();
  });
});