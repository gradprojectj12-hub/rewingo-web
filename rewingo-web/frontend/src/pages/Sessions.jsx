import { useState, useEffect } from 'react';
import api from '../services/api';

export default function Sessions() {
  const [sessions, setSessions] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');

  useEffect(() => {
    api.get('/sessions/me').then(({ data }) => setSessions(data)).catch((e) => setError(e.message)).finally(() => setLoading(false));
  }, []);

  if (loading) return <div className="container"><div className="card">Loading sessions...</div></div>;
  if (error) return <div className="container"><p className="error">{error}</p></div>;

  const getActivityIcon = (session) => {
    if (session.status === 'completed' && session.pointsEarned > 0) return '♻️';
    return '🔄';
  };

  const getActivityColor = (session) => {
    if (session.status === 'completed' && session.pointsEarned > 0) return '#e8f5e9';
    return '#f5f5f5';
  };

  const getTimeAgo = (date) => {
    const seconds = Math.floor((new Date() - new Date(date)) / 1000);
    if (seconds < 60) return 'Just now';
    if (seconds < 3600) return `${Math.floor(seconds / 60)} minutes ago`;
    if (seconds < 86400) return `${Math.floor(seconds / 3600)} hours ago`;
    if (seconds < 604800) return `${Math.floor(seconds / 86400)} days ago`;
    return `${Math.floor(seconds / 604800)} weeks ago`;
  };

  return (
    <div className="container" style={{ paddingBottom: '100px' }}>
      <h1 style={{ marginBottom: '0.5rem', fontSize: '1.8rem', textAlign: 'center' }}>Activity History</h1>
      <p style={{ color: '#666', marginBottom: '2rem' }}>Your recycling sessions and rewards</p>

      {sessions.length === 0 ? (
        <div className="card" style={{ textAlign: 'center', padding: '3rem' }}>
          <div style={{ fontSize: '4rem', marginBottom: '1rem' }}>📦</div>
          <p style={{ fontSize: '1.1rem', color: '#666' }}>No sessions yet</p>
          <p style={{ fontSize: '0.9rem', color: '#999', marginTop: '0.5rem' }}>Scan a QR code at a ReWinGo machine to start recycling</p>
        </div>
      ) : (
        <div style={{ display: 'flex', flexDirection: 'column', gap: '1rem' }}>
          {sessions.map((s) => (
            <div key={s._id} className="card" style={{ padding: '1.2rem' }}>
              <div style={{ display: 'flex', alignItems: 'center', gap: '1rem' }}>
                <div style={{ 
                  width: 56, 
                  height: 56, 
                  borderRadius: '50%', 
                  background: getActivityColor(s), 
                  display: 'flex', 
                  alignItems: 'center', 
                  justifyContent: 'center', 
                  fontSize: '1.8rem',
                  flexShrink: 0
                }}>
                  {getActivityIcon(s)}
                </div>
                <div style={{ flex: 1, minWidth: 0 }}>
                  <h4 style={{ marginBottom: '0.3rem', fontSize: '1.1rem' }}>
                    {s.status === 'completed' ? 'Recycling Session' : 'Active Session'}
                  </h4>
                  <p style={{ fontSize: '0.95rem', color: s.pointsEarned > 0 ? '#2e7d32' : '#666', fontWeight: s.pointsEarned > 0 ? '600' : 'normal' }}>
                    {s.pointsEarned > 0 ? `Earned ${s.pointsEarned} points` : 'In progress'}
                  </p>
                  {s.machineId?.name && <p style={{ fontSize: '0.85rem', color: '#999', marginTop: '0.2rem' }}>{s.machineId.name}</p>}
                </div>
                <div style={{ textAlign: 'right', fontSize: '0.85rem', color: '#999', flexShrink: 0 }}>
                  {getTimeAgo(s.startedAt)}
                </div>
              </div>
            </div>
          ))}
        </div>
      )}
    </div>
  );
}
