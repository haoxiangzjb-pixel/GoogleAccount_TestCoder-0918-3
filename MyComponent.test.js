import { render, screen } from '@testing-library/react';
import MyComponent from './MyComponent';

describe('MyComponent', () => {
  test('renders default greeting', () => {
    render(<MyComponent />);
    const greetingElement = screen.getByText(/Hello, World!/i);
    expect(greetingElement).toBeInTheDocument();
  });

  test('renders custom greeting', () => {
    render(<MyComponent name="Jest" />);
    const greetingElement = screen.getByText(/Hello, Jest!/i);
    expect(greetingElement).toBeInTheDocument();
  });
});