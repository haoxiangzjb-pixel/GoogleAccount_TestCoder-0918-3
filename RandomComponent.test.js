import { render, screen } from '@testing-library/react';
import RandomComponent from './RandomComponent';

describe('RandomComponent', () => {
  test('renders with default name', () => {
    render(<RandomComponent />);
    expect(screen.getByText(/Hello, World!/i)).toBeInTheDocument();
  });

  test('renders with custom name', () => {
    render(<RandomComponent name="Alice" />);
    expect(screen.getByText(/Hello, Alice!/i)).toBeInTheDocument();
  });
});