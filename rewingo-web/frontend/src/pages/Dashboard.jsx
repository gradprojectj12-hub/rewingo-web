import { Link } from 'react-router-dom';
import { useAuth } from '../context/AuthContext';

export default function Dashboard() {
  const { user } = useAuth();

  return (
    <div className="container" style={{ paddingBottom: '100px' }}>
      <p style={{ color: '#666', marginBottom: '0.3rem' }}>Welcome back,</p>
      <h1 style={{ fontSize: '2rem', fontWeight: 'bold', marginBottom: '1.5rem' }}>{user?.firstName}</h1>

      {/* Points Card */}
      <div className="points-card" style={{ maxWidth: 200, marginBottom: '2rem', padding: '1.5rem', textAlign: 'left', borderRadius: '16px' }}>
        <p style={{ fontSize: '0.9rem', marginBottom: '0.5rem', opacity: 0.9 }}>Your Points Balance</p>
        <p style={{ fontSize: '3rem', fontWeight: 'bold', margin: '0.5rem 0' }}>{user?.points ?? 0}</p>
        <p style={{ fontSize: '0.9rem', opacity: 0.9 }}>points</p>
      </div>

      {/* Quick Actions */}
      <h3 style={{ marginBottom: '1rem', fontSize: '1.2rem' }}>Quick Actions</h3>
      
      <div className="card" style={{ padding: '1.5rem', marginBottom: '1rem', cursor: 'pointer' }}>
        <div style={{ display: 'flex', alignItems: 'center', gap: '1rem' }}>
          <div style={{ 
            width: 56, 
            height: 56, 
            borderRadius: '12px', 
            background: '#e8f5e9',
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'center',
            fontSize: '1.8rem'
          }}>
            📷
          </div>
          <h4 style={{ fontSize: '1.1rem' }}>Scan QR Code</h4>
        </div>
      </div>

      <Link to="/machines" style={{ textDecoration: 'none' }}>
        <div className="card" style={{ padding: '1.5rem', marginBottom: '2rem', cursor: 'pointer' }}>
          <div style={{ display: 'flex', alignItems: 'center', gap: '1rem' }}>
            <div style={{ 
              width: 56, 
              height: 56, 
              borderRadius: '12px', 
              background: '#e8f5e9',
              display: 'flex',
              alignItems: 'center',
              justifyContent: 'center',
              fontSize: '1.8rem'
            }}>
              📍
            </div>
            <h4 style={{ fontSize: '1.1rem', color: '#333' }}>Find Machines</h4>
          </div>
        </div>
      </Link>

      {/* Recent Activity */}
      <h3 style={{ marginBottom: '1rem', fontSize: '1.2rem' }}>Recent Activity</h3>
      
      <div className="card" style={{ padding: '1rem' }}>
        <div style={{ display: 'flex', alignItems: 'center', gap: '1rem' }}>
          <div style={{ 
            width: 48, 
            height: 48, 
            borderRadius: '50%', 
            background: '#e8f5e9',
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'center',
            fontSize: '1.3rem'
          }}>
            ♻️
          </div>
          <div style={{ flex: 1 }}>
            <p style={{ fontWeight: '600', marginBottom: '0.2rem' }}>Recycling Session</p>
            <p style={{ fontSize: '0.85rem', color: '#666' }}>Earned 50 points</p>
          </div>
          <p style={{ color: '#999', fontSize: '0.8rem' }}>2 hours ago</p>
        </div>
      </div>
    </div>
  );
}
