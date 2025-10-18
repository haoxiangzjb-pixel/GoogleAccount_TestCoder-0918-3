import React from 'react';
import { render, screen } from '@testing-library/react';
import MyComponent from './MyComponent';

describe('MyComponent', () => {
  test('renders the component with the given name', () => {
    render(<MyComponent name="John" />);
    
    const headingElement = screen.getByText(/Hello, John!/i);
    expect(headingElement).toBeInTheDocument();
  });

  test('renders children correctly', () => {
    render(
      <MyComponent name="Jane">
        <p>Child content</p>
      </MyComponent>
    );
    
    const childElement = screen.getByText(/Child content/i);
    expect(childElement).toBeInTheDocument();
  });

  test('displays correct greeting with different name', () => {
    render(<MyComponent name="Alice" />);
    
    const headingElement = screen.getByText(/Hello, Alice!/i);
    expect(headingElement).toBeInTheDocument();
  });
});