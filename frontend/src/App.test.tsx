import { render, screen, fireEvent, waitFor, act } from '@testing-library/react';
import { vi } from 'vitest';
import App from './App';

// Mock fetch globally
global.fetch = vi.fn();

describe('App Component', () => {
  beforeEach(() => {
    vi.clearAllMocks();
  });

  it('renders the main heading', () => {
    render(<App />);
    expect(screen.getByText('React Frontend')).toBeInTheDocument();
  });

  it('renders welcome message', () => {
    render(<App />);
    expect(screen.getByText('Welcome to your React + NestJS application!')).toBeInTheDocument();
  });

  it('renders backend connection section', () => {
    render(<App />);
    expect(screen.getByText('Backend Connection')).toBeInTheDocument();
  });

  it('shows loading state initially', () => {
    render(<App />);
    expect(screen.getByText('Loading...', { selector: 'p' })).toBeInTheDocument();
  });

  it('fetches data from backend on mount', async () => {
    const mockResponse = 'Hello from NestJS!';
    (global.fetch as any).mockResolvedValueOnce({
      text: () => Promise.resolve(mockResponse),
    });

    render(<App />);

    await waitFor(() => {
      expect(global.fetch).toHaveBeenCalledWith('http://localhost:3000');
    });

    await waitFor(() => {
      expect(screen.getByText(mockResponse)).toBeInTheDocument();
    });
  });

  it('handles fetch error gracefully', async () => {
    (global.fetch as any).mockRejectedValueOnce(new Error('Network error'));

    render(<App />);

    await waitFor(() => {
      expect(screen.getByText('Error connecting to backend')).toBeInTheDocument();
    });
  });

  it('refreshes data when refresh button is clicked', async () => {
    const mockResponse = 'Updated message';
    (global.fetch as any).mockResolvedValue({
      text: () => Promise.resolve(mockResponse),
    });

    render(<App />);

    // Wait for initial load
    await waitFor(() => {
      expect(screen.getByText(mockResponse)).toBeInTheDocument();
    });

    // Click refresh button
    const refreshButton = screen.getByText('Refresh Backend');
    fireEvent.click(refreshButton);

    // Should show loading state
    expect(screen.getByText('Loading...', { selector: 'p' })).toBeInTheDocument();

    // Should fetch again
    await waitFor(() => {
      expect(global.fetch).toHaveBeenCalledTimes(2);
    });
  });

  it('disables refresh button during loading', async () => {
    (global.fetch as any).mockImplementation(() => new Promise(() => {})); // Never resolves

    render(<App />);

    // Wait for the button to be in loading state
    await waitFor(() => {
      const refreshButton = screen.getByText('Loading...', { selector: 'button' });
      expect(refreshButton).toBeDisabled();
    });
  });
});
