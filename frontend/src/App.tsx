import React, { useState, useEffect } from 'react';
import './App.css';

function App() {
  const [backendMessage, setBackendMessage] = useState<string>('');
  const [loading, setLoading] = useState<boolean>(false);

  const fetchFromBackend = async () => {
    setLoading(true);
    try {
      const response = await fetch('http://localhost:3000');
      const data = await response.text();
      setBackendMessage(data);
    } catch (error) {
      setBackendMessage('Error connecting to backend');
      console.error('Error:', error);
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    fetchFromBackend();
  }, []);

  return (
    <div className="App">
      <header className="App-header">
        <h1>React Frontend!</h1>
        <p>Welcome to your React + NestJS application!</p>
        
        <div className="backend-section">
          <h2>Backend Connection</h2>
          {loading ? (
            <p>Loading...</p>
          ) : (
            <p className="backend-message">{backendMessage}</p>
          )}
          <button onClick={fetchFromBackend} disabled={loading}>
            {loading ? 'Loading...' : 'Refresh Backend'}
          </button>
        </div>
      </header>
    </div>
  );
}

export default App;
