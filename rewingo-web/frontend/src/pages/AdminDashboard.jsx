import { useState, useEffect } from 'react';
import { Link } from 'react-router-dom';
import api from '../services/api';

export default function AdminDashboard() {
  const [stats, setStats] = useState(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    api.get('/admin/stats').then(({ data }) => setStats(data)).catch(() => setStats({})).finally(() => setLoading(false));
  }, []);

  if (loading) return <div className="container">Loading...</div>;

  return (
    <div className="container" style={{ paddingBottom: '100px' }}>
      <h1 style={{ textAlign: 'center', marginBottom: '1.5rem', fontSize: '1.8rem' }}>Admin Dashboard</h1>

      <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fill, minmax(180px, 1fr))', gap: '1rem', marginBottom: '2rem' }}>
        <div className="card">
          <h3 style={{ fontSize: '1rem', color: '#666' }}>Total Users</h3>
          <p style={{ fontSize: '2rem', fontWeight: 'bold' }}>{stats?.totalUsers ?? 0}</p>
        </div>
        <div className="card">
          <h3 style={{ fontSize: '1rem', color: '#666' }}>Sessions</h3>
          <p style={{ fontSize: '2rem', fontWeight: 'bold' }}>{stats?.totalSessions ?? 0}</p>
        </div>
        <div className="card">
          <h3 style={{ fontSize: '1rem', color: '#666' }}>Login Logs</h3>
          <p style={{ fontSize: '2rem', fontWeight: 'bold' }}>{stats?.loginLogsCount ?? 0}</p>
        </div>
      </div>

      <div className="card">
        <h3 style={{ marginBottom: '0.5rem' }}>Quick links</h3>
        <p><Link to="/admin/users">Manage Users</Link></p>
        <p><Link to="/admin/logs">View Login Logs</Link></p>
      </div>

      {stats?.recentLogins?.length > 0 && (
        <div className="card" style={{ marginTop: '1rem' }}>
          <h3 style={{ marginBottom: '0.5rem' }}>Recent logins</h3>
          <ul style={{ listStyle: 'none' }}>
            {stats.recentLogins.slice(0, 10).map((log) => (
              <li key={log._id} style={{ padding: '0.4rem 0', borderBottom: '1px solid #eee' }}>
                {log.userName} ({log.email}) – {new Date(log.createdAt).toLocaleString()}
              </li>
            ))}
          </ul>
        </div>
      )}
    </div>
  );
}
