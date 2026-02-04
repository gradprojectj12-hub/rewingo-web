import { useState, useEffect } from 'react';
import api from '../services/api';

export default function AdminLoginLogs() {
  const [logs, setLogs] = useState([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    api.get('/admin/login-logs').then(({ data }) => setLogs(data)).catch(() => setLogs([])).finally(() => setLoading(false));
  }, []);

  if (loading) return <div className="container">Loading...</div>;

  return (
    <div className="container" style={{ paddingBottom: '100px' }}>
      <h1 style={{ textAlign: 'center', marginBottom: '1.5rem', fontSize: '1.8rem' }}>Login Logs</h1>
      <div className="card">
        <table style={{ width: '100%', borderCollapse: 'collapse' }}>
          <thead>
            <tr style={{ borderBottom: '2px solid #eee', textAlign: 'left' }}>
              <th style={{ padding: '0.6rem' }}>User</th>
              <th style={{ padding: '0.6rem' }}>Email</th>
              <th style={{ padding: '0.6rem' }}>Time</th>
            </tr>
          </thead>
          <tbody>
            {logs.map((log) => (
              <tr key={log._id} style={{ borderBottom: '1px solid #eee' }}>
                <td style={{ padding: '0.6rem' }}>{log.userName}</td>
                <td style={{ padding: '0.6rem' }}>{log.email}</td>
                <td style={{ padding: '0.6rem', fontSize: '0.9rem', color: '#666' }}>{new Date(log.createdAt).toLocaleString()}</td>
              </tr>
            ))}
          </tbody>
        </table>
        {logs.length === 0 && <p style={{ padding: '1rem', color: '#666' }}>No login logs yet.</p>}
      </div>
    </div>
  );
}
