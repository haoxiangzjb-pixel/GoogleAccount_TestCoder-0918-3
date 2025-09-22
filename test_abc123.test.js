import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import ButtonComponent from './ButtonComponent';

describe('ButtonComponent', () => {
  test('renders button with correct text', () => {
    render(<ButtonComponent>Click Me</ButtonComponent>);
    expect(screen.getByText('Click Me')).toBeInTheDocument();
  });

  test('calls onClick when clicked', () => {
    const handleClick = jest.fn();
    render(<ButtonComponent onClick={handleClick}>Click Me</ButtonComponent>);
    
    fireEvent.click(screen.getByText('Click Me'));
    expect(handleClick).toHaveBeenCalledTimes(1);
  });

  test('is disabled when disabled prop is true', () => {
    render(<ButtonComponent disabled>Click Me</ButtonComponent>);
    expect(screen.getByText('Click Me')).toBeDisabled();
  });

  test('is not disabled by default', () => {
    render(<ButtonComponent>Click Me</ButtonComponent>);
    expect(screen.getByText('Click Me')).not.toBeDisabled();
  });
});