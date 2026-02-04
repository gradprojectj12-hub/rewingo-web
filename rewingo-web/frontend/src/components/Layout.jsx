import { Outlet, NavLink, useNavigate } from 'react-router-dom';
import { useAuth } from '../context/AuthContext';
import { useEffect } from 'react';

export default function Layout() {
  const { user, loading } = useAuth();
  const navigate = useNavigate();

  useEffect(() => {
    if (!loading && !user) navigate('/login', { replace: true });
  }, [user, loading, navigate]);

  if (loading || !user) return <div className="container">Loading...</div>;

  return (
    <div style={{ minHeight: '100vh', display: 'flex', flexDirection: 'column', background: '#f0f4f0' }}>
      {/* Top Header */}
      <header style={{ 
        background: '#43a047', 
        color: 'white', 
        padding: '1rem 1.5rem',
        textAlign: 'center',
        boxShadow: '0 2px 8px rgba(0,0,0,0.1)'
      }}>
        <h1 style={{ fontSize: '1.5rem', fontWeight: '600' }}>ReWinGo</h1>
      </header>

      {/* Main Content */}
      <main style={{ flex: 1, paddingBottom: '80px' }}>
        <Outlet />
      </main>

      {/* Bottom Navigation Bar */}
      <nav style={{
        position: 'fixed',
        bottom: 0,
        left: 0,
        right: 0,
        background: 'white',
        display: 'flex',
        justifyContent: 'space-around',
        alignItems: 'center',
        padding: '0.5rem 0',
        boxShadow: '0 -2px 12px rgba(0,0,0,0.1)',
        borderTop: '1px solid #e0e0e0',
        zIndex: 1000
      }}>
        <NavLink 
          to="/" 
          end
          style={({ isActive }) => ({
            display: 'flex',
            flexDirection: 'column',
            alignItems: 'center',
            padding: '0.5rem 1rem',
            textDecoration: 'none',
            color: isActive ? '#43a047' : '#666',
            fontSize: '0.75rem',
            fontWeight: isActive ? '600' : '400',
            transition: 'color 0.2s'
          })}
        >
          <span style={{ fontSize: '1.5rem', marginBottom: '0.2rem' }}>🏠</span>
          <span>Home</span>
        </NavLink>

        <NavLink 
          to="/sessions"
          style={({ isActive }) => ({
            display: 'flex',
            flexDirection: 'column',
            alignItems: 'center',
            padding: '0.5rem 1rem',
            textDecoration: 'none',
            color: isActive ? '#43a047' : '#666',
            fontSize: '0.75rem',
            fontWeight: isActive ? '600' : '400',
            transition: 'color 0.2s'
          })}
        >
          <span style={{ fontSize: '1.5rem', marginBottom: '0.2rem' }}>🕐</span>
          <span>History</span>
        </NavLink>

        <NavLink 
          to="/products"
          style={({ isActive }) => ({
            display: 'flex',
            flexDirection: 'column',
            alignItems: 'center',
            padding: '0.5rem 1rem',
            textDecoration: 'none',
            color: isActive ? '#43a047' : '#666',
            fontSize: '0.75rem',
            fontWeight: isActive ? '600' : '400',
            transition: 'color 0.2s'
          })}
        >
          <span style={{ fontSize: '1.5rem', marginBottom: '0.2rem' }}>🛍️</span>
          <span>Products</span>
        </NavLink>

        <NavLink 
          to="/reference"
          style={({ isActive }) => ({
            display: 'flex',
            flexDirection: 'column',
            alignItems: 'center',
            padding: '0.5rem 1rem',
            textDecoration: 'none',
            color: isActive ? '#43a047' : '#666',
            fontSize: '0.75rem',
            fontWeight: isActive ? '600' : '400',
            background: isActive ? '#e8f5e9' : 'transparent',
            borderRadius: '50%',
            transition: 'all 0.2s'
          })}
        >
          <span style={{ fontSize: '1.5rem', marginBottom: '0.2rem' }}>ℹ️</span>
          <span>Reference</span>
        </NavLink>

        <NavLink 
          to="/settings"
          style={({ isActive }) => ({
            display: 'flex',
            flexDirection: 'column',
            alignItems: 'center',
            padding: '0.5rem 1rem',
            textDecoration: 'none',
            color: isActive ? '#43a047' : '#666',
            fontSize: '0.75rem',
            fontWeight: isActive ? '600' : '400',
            transition: 'color 0.2s'
          })}
        >
          <span style={{ fontSize: '1.5rem', marginBottom: '0.2rem' }}>⚙️</span>
          <span>Settings</span>
        </NavLink>
      </nav>
    </div>
  );
}
