import { useAuth } from '../context/AuthContext';

export default function Products() {
  const { user } = useAuth();

  const products = [
    { id: 1, name: 'Protein Bar', points: 40, icon: '🏋️', color: '#ffb74d' },
    { id: 2, name: 'Balance Chips', points: 35, icon: '🥨', color: '#ffd54f' },
    { id: 3, name: 'Forno Chips', points: 35, icon: '🌱', color: '#aed581' },
    { id: 4, name: 'Dark Chocolate', points: 45, icon: '🍫', color: '#8d6e63' },
    { id: 5, name: 'Energy Drink', points: 30, icon: '⚡', color: '#4fc3f7' },
    { id: 6, name: 'Fruit Juice', points: 25, icon: '🧃', color: '#ff8a65' },
  ];

  return (
    <div className="container" style={{ paddingBottom: '100px' }}>
      <h1 style={{ textAlign: 'center', marginBottom: '1.5rem', fontSize: '1.8rem' }}>Products</h1>

      {/* Points Header */}
      <div className="points-card" style={{ marginBottom: '2rem', padding: '1.5rem' }}>
        <p style={{ fontSize: '1rem', marginBottom: '0.3rem', opacity: 0.9 }}>Your Points</p>
        <p style={{ fontSize: '3rem', fontWeight: 'bold' }}>{user?.points ?? 0}</p>
      </div>

      {/* Products Grid */}
      <div style={{ display: 'grid', gridTemplateColumns: 'repeat(2, 1fr)', gap: '1rem' }}>
        {products.map((product) => (
          <div key={product.id} className="card" style={{ padding: '1rem', textAlign: 'center' }}>
            <div style={{ 
              width: '100%', 
              height: 120, 
              borderRadius: '12px', 
              background: product.color || '#e0e0e0',
              display: 'flex',
              alignItems: 'center',
              justifyContent: 'center',
              fontSize: '3rem',
              marginBottom: '0.8rem'
            }}>
              {product.icon}
            </div>
            <h3 style={{ marginBottom: '0.3rem', fontSize: '1rem' }}>{product.name}</h3>
            <p style={{ display: 'flex', alignItems: 'center', justifyContent: 'center', gap: '0.3rem', color: '#43a047', fontWeight: '600', fontSize: '0.95rem', marginBottom: '0.8rem' }}>
              <span>⭐</span> {product.points} pts
            </p>
            <button 
              className="btn btn-primary" 
              style={{ width: '100%', padding: '0.7rem', fontSize: '0.95rem' }}
              disabled={user && user.points < product.points}
            >
              Redeem
            </button>
          </div>
        ))}
      </div>
    </div>
  );
}
