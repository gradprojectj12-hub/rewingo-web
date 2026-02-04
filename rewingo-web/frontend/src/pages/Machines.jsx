import { useState, useEffect } from 'react';
import api from '../services/api';
import { useIoT } from '../hooks/useIoT';

export default function Machines() {
  const [machines, setMachines] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');
  useIoT((msg) => {
    if (msg.type === 'machine_status' || msg.type === 'machine_online' || msg.type === 'machine_offline') {
      setMachines((prev) => {
        const next = [...prev];
        const i = next.findIndex((m) => m.machineId === msg.machineId);
        if (i >= 0) {
          next[i] = { ...next[i], status: msg.status || (msg.type === 'machine_offline' ? 'offline' : 'online'), lastSeen: new Date() };
        }
        return next;
      });
    }
  });

  useEffect(() => {
    api.get('/machines').then(({ data }) => setMachines(data)).catch((e) => setError(e.message)).finally(() => setLoading(false));
  }, []);

  if (loading) return <div className="container">Loading machines...</div>;
  if (error) return <div className="container"><p className="error">{error}</p></div>;

  return (
    <div className="container" style={{ paddingBottom: '100px' }}>
      <h1 style={{ textAlign: 'center', marginBottom: '0.5rem', fontSize: '1.8rem' }}>Find Machines</h1>
      <p style={{ color: '#666', marginBottom: '2rem', textAlign: 'center' }}>Real-time status from connected machines</p>

      <div style={{ display: 'grid', gap: '1rem', gridTemplateColumns: 'repeat(auto-fill, minmax(280px, 1fr))' }}>
        {machines.length === 0 ? (
          <div className="card" style={{ textAlign: 'center', padding: '3rem' }}>
            <div style={{ fontSize: '4rem', marginBottom: '1rem' }}>📍</div>
            <p style={{ fontSize: '1.1rem', color: '#666' }}>No machines registered yet</p>
            <p style={{ fontSize: '0.9rem', color: '#999', marginTop: '0.5rem' }}>Machines will appear here when connected</p>
          </div>
        ) : (
          machines.map((m) => (
            <div key={m._id} className="card" style={{ padding: '1.2rem' }}>
              <div style={{ display: 'flex', alignItems: 'center', gap: '1rem' }}>
                <div style={{ 
                  width: 50, 
                  height: 50, 
                  borderRadius: '12px', 
                  background: m.status === 'online' ? '#e8f5e9' : m.status === 'busy' ? '#fff9c4' : '#ffebee',
                  display: 'flex',
                  alignItems: 'center',
                  justifyContent: 'center',
                  fontSize: '1.5rem',
                  flexShrink: 0
                }}>
                  🏭
                </div>
                <div style={{ flex: 1 }}>
                  <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: '0.3rem' }}>
                    <strong style={{ fontSize: '1.1rem' }}>{m.name}</strong>
                    <span className={`badge badge-${m.status === 'online' ? 'online' : m.status === 'busy' ? 'busy' : 'offline'}`}>
                      {m.status || 'offline'}
                    </span>
                  </div>
                  <p style={{ fontSize: '0.9rem', color: '#666' }}>{m.location}</p>
                </div>
              </div>
            </div>
          ))
        )}
      </div>
    </div>
  );
}
