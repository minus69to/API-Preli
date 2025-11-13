import { render, screen } from '@testing-library/react';
import App from './App';

describe('App Component', () => {
  test('renders Hello World heading', () => {
    render(<App />);
    const headingElement = screen.getByText(/Hello World!/i);
    expect(headingElement).toBeInTheDocument();
  });

  test('renders welcome message', () => {
    render(<App />);
    const welcomeElement = screen.getByText(/Welcome to the CI\/CD Pipeline Demo/i);
    expect(welcomeElement).toBeInTheDocument();
  });

  test('displays health endpoint information', () => {
    render(<App />);
    const healthElement = screen.getByText(/Health endpoint:/i);
    expect(healthElement).toBeInTheDocument();
  });

  test('shows success message', () => {
    render(<App />);
    const successElement = screen.getByText(/Application is running successfully/i);
    expect(successElement).toBeInTheDocument();
  });
});
