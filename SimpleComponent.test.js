import { render, screen } from '@testing-library/react';
import SimpleComponent from './SimpleComponent';

describe('SimpleComponent', () => {
  test('renders default greeting', () => {
    render(<SimpleComponent />);
    expect(screen.getByText(/Hello, World!/i)).toBeInTheDocument();
  });

  test('renders custom greeting', () => {
    render(<SimpleComponent name="Jest" />);
    expect(screen.getByText(/Hello, Jest!/i)).toBeInTheDocument();
  });
});