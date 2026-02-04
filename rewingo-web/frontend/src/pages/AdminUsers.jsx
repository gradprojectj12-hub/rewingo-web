import { useState, useEffect } from 'react';
import api from '../services/api';

export default function AdminUsers() {
  const [users, setUsers] = useState([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    api.get('/users').then(({ data }) => setUsers(data)).catch(() => setUsers([])).finally(() => setLoading(false));
  }, []);

  const updatePoints = async (userId, points) => {
    try {
      await api.patch(`/users/${userId}/points`, { points: parseInt(points, 10) });
      setUsers((prev) => prev.map((u) => (u._id === userId ? { ...u, points: parseInt(points, 10) } : u)));
    } catch (e) {
      alert(e.message);
    }
  };

  if (loading) return <div className="container">Loading users...</div>;

  return (
    <div className="container" style={{ paddingBottom: '100px' }}>
      <h1 style={{ textAlign: 'center', marginBottom: '1.5rem', fontSize: '1.8rem' }}>Users</h1>
      <div className="card">
        <table style={{ width: '100%', borderCollapse: 'collapse' }}>
          <thead>
            <tr style={{ borderBottom: '2px solid #eee', textAlign: 'left' }}>
              <th style={{ padding: '0.6rem' }}>Name</th>
              <th style={{ padding: '0.6rem' }}>Email</th>
              <th style={{ padding: '0.6rem' }}>Points</th>
              <th style={{ padding: '0.6rem' }}>Joined</th>
            </tr>
          </thead>
          <tbody>
            {users.map((u) => (
              <tr key={u._id} style={{ borderBottom: '1px solid #eee' }}>
                <td style={{ padding: '0.6rem' }}>{u.firstName} {u.lastName}</td>
                <td style={{ padding: '0.6rem' }}>{u.email}</td>
                <td style={{ padding: '0.6rem' }}>
                  <input
                    type="number"
                    defaultValue={u.points}
                    style={{ width: 70 }}
                    onBlur={(e) => updatePoints(u._id, e.target.value)}
                  />
                </td>
                <td style={{ padding: '0.6rem', fontSize: '0.9rem', color: '#666' }}>{new Date(u.createdAt).toLocaleDateString()}</td>
              </tr>
            ))}
          </tbody>
        </table>
        {users.length === 0 && <p style={{ padding: '1rem', color: '#666' }}>No users yet.</p>}
      </div>
    </div>
  );
}
