import { useAuth } from '../context/AuthContext';
import { useNavigate } from 'react-router-dom';

export default function Settings() {
  const { user, logout } = useAuth();
  const navigate = useNavigate();

  const handleLogout = () => {
    logout();
    navigate('/login');
  };

  const getInitials = () => {
    if (!user) return '?';
    return (user.firstName?.charAt(0) || '') + (user.lastName?.charAt(0) || '');
  };

  return (
    <div className="container" style={{ paddingBottom: '100px' }}>
      <h1 style={{ textAlign: 'center', marginBottom: '2rem', fontSize: '1.8rem' }}>Settings</h1>

      <div className="card" style={{ padding: '1.5rem', marginBottom: '1.5rem' }}>
        <div style={{ display: 'flex', alignItems: 'center', gap: '1rem', marginBottom: '1.5rem', paddingBottom: '1.5rem', borderBottom: '1px solid #eee' }}>
          <div style={{ 
            width: 70, 
            height: 70, 
            borderRadius: '50%', 
            background: '#43a047',
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'center',
            fontSize: '1.5rem',
            color: 'white',
            fontWeight: 'bold',
            flexShrink: 0
          }}>
            {getInitials()}
          </div>
          <div>
            <h2 style={{ fontSize: '1.3rem', marginBottom: '0.3rem' }}>{user?.firstName} {user?.lastName}</h2>
            <p style={{ color: '#666', fontSize: '0.95rem' }}>{user?.email}</p>
          </div>
        </div>

        <div style={{ display: 'flex', flexDirection: 'column', gap: '0.8rem' }}>
          <div style={{ display: 'flex', justifyContent: 'space-between', padding: '0.5rem 0' }}>
            <span style={{ color: '#666' }}>First Name</span>
            <span style={{ fontWeight: '500' }}>{user?.firstName}</span>
          </div>
          <div style={{ display: 'flex', justifyContent: 'space-between', padding: '0.5rem 0' }}>
            <span style={{ color: '#666' }}>Last Name</span>
            <span style={{ fontWeight: '500' }}>{user?.lastName}</span>
          </div>
          <div style={{ display: 'flex', justifyContent: 'space-between', padding: '0.5rem 0' }}>
            <span style={{ color: '#666' }}>Age</span>
            <span style={{ fontWeight: '500' }}>{user?.age || '-'}</span>
          </div>
          <div style={{ display: 'flex', justifyContent: 'space-between', padding: '0.5rem 0' }}>
            <span style={{ color: '#666' }}>Email</span>
            <span style={{ fontWeight: '500' }}>{user?.email}</span>
          </div>
          <div style={{ display: 'flex', justifyContent: 'space-between', padding: '0.5rem 0' }}>
            <span style={{ color: '#666' }}>Points</span>
            <span style={{ fontWeight: '600', color: '#43a047' }}>{user?.points ?? 0} pts</span>
          </div>
        </div>
      </div>

      <div className="card" style={{ padding: '1.5rem', marginBottom: '1.5rem' }}>
        <h3 style={{ marginBottom: '1rem', fontSize: '1.1rem' }}>Language</h3>
        <div style={{ display: 'flex', flexDirection: 'column', gap: '0.8rem' }}>
          <label style={{ display: 'flex', alignItems: 'center', gap: '0.8rem', cursor: 'pointer', padding: '0.5rem 0' }}>
            <input type="radio" name="language" defaultChecked style={{ width: 20, height: 20, accentColor: '#43a047' }} />
            <span>English</span>
            <span style={{ marginLeft: 'auto' }}>🇬🇧</span>
          </label>
          <label style={{ display: 'flex', alignItems: 'center', gap: '0.8rem', cursor: 'pointer', padding: '0.5rem 0' }}>
            <input type="radio" name="language" style={{ width: 20, height: 20, accentColor: '#43a047' }} />
            <span>العربية</span>
            <span style={{ marginLeft: 'auto' }}>🇸🇦</span>
          </label>
        </div>
      </div>

      <div className="card" style={{ padding: '1.5rem' }}>
        <h3 style={{ marginBottom: '1rem', fontSize: '1.1rem' }}>Account</h3>
        <button 
          style={{ 
            width: '100%', 
            padding: '1rem', 
            background: 'none', 
            border: 'none',
            display: 'flex',
            alignItems: 'center',
            gap: '0.8rem',
            cursor: 'pointer',
            fontSize: '1rem',
            borderBottom: '1px solid #eee',
            marginBottom: '0.5rem'
          }}
        >
          <span style={{ fontSize: '1.2rem' }}>✏️</span>
          <span>Edit Profile</span>
          <span style={{ marginLeft: 'auto', color: '#999' }}>›</span>
        </button>
        <button 
          onClick={handleLogout}
          style={{ 
            width: '100%', 
            padding: '1rem', 
            background: 'none', 
            border: 'none',
            display: 'flex',
            alignItems: 'center',
            gap: '0.8rem',
            cursor: 'pointer',
            fontSize: '1rem',
            color: '#e53935'
          }}
        >
          <span style={{ fontSize: '1.2rem' }}>🚪</span>
          <span>Logout</span>
        </button>
      </div>

      {user?.role === 'admin' && (
        <div className="card" style={{ padding: '1.5rem', marginTop: '1.5rem', background: '#fff3e0', borderLeft: '4px solid #ff9800' }}>
          <h3 style={{ marginBottom: '1rem', fontSize: '1.1rem', color: '#e65100' }}>Admin Panel</h3>
          <div style={{ display: 'flex', flexDirection: 'column', gap: '0.5rem' }}>
            <a href="/admin" style={{ padding: '0.8rem 0', display: 'flex', alignItems: 'center', gap: '0.5rem' }}>
              <span>📊</span> Dashboard
            </a>
            <a href="/admin/users" style={{ padding: '0.8rem 0', display: 'flex', alignItems: 'center', gap: '0.5rem' }}>
              <span>👥</span> Manage Users
            </a>
            <a href="/admin/logs" style={{ padding: '0.8rem 0', display: 'flex', alignItems: 'center', gap: '0.5rem' }}>
              <span>📋</span> Login Logs
            </a>
          </div>
        </div>
      )}
    </div>
  );
}
