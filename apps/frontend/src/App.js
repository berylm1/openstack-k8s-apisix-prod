import React, { useState, useEffect } from 'react';

function App() {
  const [message, setMessage] = useState('Loading...');
  const [error, setError] = useState(null);

  useEffect(() => {
    fetch('/api/hello')
      .then(response => response.json())
      .then(data => setMessage(data.message + ' (from ' + data.host + ')'))
      .catch(err => setError('Error connecting to backend'));
  }, []);

  return (
    <div style={{ 
      textAlign: 'center', 
      marginTop: '50px',
      fontFamily: 'Arial, sans-serif'
    }}>
      <h1>Kubernetes DevOps Project</h1>
      <p style={{ fontSize: '24px', color: error ? 'red' : 'green' }}>
        {error || message}
      </p>
    </div>
  );
}

export default App;
