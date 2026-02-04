export default function Reference() {
  return (
    <div className="container" style={{ paddingBottom: '100px' }}>
      <h1 style={{ textAlign: 'center', marginBottom: '2rem', fontSize: '1.8rem' }}>Machine Usage Guide</h1>

      <div style={{ textAlign: 'center', marginBottom: '2rem' }}>
        <div style={{ 
          width: 80, 
          height: 80, 
          borderRadius: '50%', 
          border: '3px solid #43a047',
          margin: '0 auto 1rem',
          display: 'flex',
          alignItems: 'center',
          justifyContent: 'center',
          fontSize: '2rem',
          color: '#43a047'
        }}>
          ℹ️
        </div>
        <h2 style={{ fontSize: '1.5rem', marginBottom: '0.5rem' }}>Machine Usage Guide</h2>
      </div>

      <div className="card" style={{ marginBottom: '1rem', padding: '1.5rem' }}>
        <div style={{ display: 'flex', alignItems: 'flex-start', gap: '1rem' }}>
          <div style={{ 
            width: 50, 
            height: 50, 
            borderRadius: '12px', 
            background: '#e8f5e9',
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'center',
            fontSize: '1.5rem',
            flexShrink: 0
          }}>
            📱
          </div>
          <div>
            <h3 style={{ fontSize: '1.1rem', marginBottom: '0.5rem' }}>Step 1: Scan QR Code</h3>
            <p style={{ color: '#666', lineHeight: 1.6 }}>Open the app and scan the QR code displayed on the smart machine screen</p>
          </div>
        </div>
      </div>

      <div className="card" style={{ marginBottom: '1rem', padding: '1.5rem' }}>
        <div style={{ display: 'flex', alignItems: 'flex-start', gap: '1rem' }}>
          <div style={{ 
            width: 50, 
            height: 50, 
            borderRadius: '12px', 
            background: '#e8f5e9',
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'center',
            fontSize: '1.5rem',
            flexShrink: 0
          }}>
            👆
          </div>
          <div>
            <h3 style={{ fontSize: '1.1rem', marginBottom: '0.5rem' }}>Step 2: Select Operation</h3>
            <p style={{ color: '#666', lineHeight: 1.6 }}>Select your desired operation on the smart machine screen (Recycling or Shopping)</p>
          </div>
        </div>
      </div>

      <div className="card" style={{ marginBottom: '1.5rem', padding: '1.5rem' }}>
        <div style={{ display: 'flex', alignItems: 'flex-start', gap: '1rem' }}>
          <div style={{ 
            width: 50, 
            height: 50, 
            borderRadius: '12px', 
            background: '#e8f5e9',
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'center',
            fontSize: '1.5rem',
            flexShrink: 0
          }}>
            ♻️
          </div>
          <div>
            <h3 style={{ fontSize: '1.1rem', marginBottom: '0.5rem' }}>Step 3: Start Session</h3>
            <p style={{ color: '#666', lineHeight: 1.6 }}>Follow the instructions on the machine screen to deposit materials and complete the operation</p>
          </div>
        </div>
      </div>

      <div className="card" style={{ background: '#e8f5e9', padding: '1.5rem', marginBottom: '1rem' }}>
        <div style={{ display: 'flex', alignItems: 'center', gap: '0.5rem', marginBottom: '1rem' }}>
          <span style={{ fontSize: '1.3rem' }}>♻️</span>
          <h3 style={{ color: '#2e7d32', fontSize: '1.2rem' }}>Recycling</h3>
        </div>
        <p style={{ color: '#555', lineHeight: 1.6 }}>Deposit recyclable materials in the machine to earn points. Points are automatically added to your account after completing the operation.</p>
      </div>

      <div className="card" style={{ background: '#c8e6c9', padding: '1.5rem', marginBottom: '1.5rem' }}>
        <div style={{ display: 'flex', alignItems: 'center', gap: '0.5rem', marginBottom: '1rem' }}>
          <span style={{ fontSize: '1.3rem' }}>🛒</span>
          <h3 style={{ color: '#2e7d32', fontSize: '1.2rem' }}>Vending</h3>
        </div>
        <p style={{ color: '#555', lineHeight: 1.6 }}>Use your points to purchase healthy products from the machine. Select your desired product on the machine screen and use points to purchase.</p>
      </div>

      <div className="card" style={{ background: '#c8e6c9', padding: '1.5rem' }}>
        <div style={{ display: 'flex', alignItems: 'center', gap: '0.5rem', marginBottom: '1rem' }}>
          <span style={{ fontSize: '1.3rem' }}>⭐</span>
          <h3 style={{ color: '#2e7d32', fontSize: '1.2rem' }}>Points per Item</h3>
        </div>
        <div style={{ display: 'flex', flexDirection: 'column', gap: '0.8rem' }}>
          <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
            <div style={{ display: 'flex', alignItems: 'center', gap: '0.5rem' }}>
              <span>💧</span>
              <span>Small Bottle</span>
            </div>
            <span style={{ background: '#43a047', color: 'white', padding: '0.3rem 0.8rem', borderRadius: '20px', fontSize: '0.9rem' }}>4 points</span>
          </div>
          <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
            <div style={{ display: 'flex', alignItems: 'center', gap: '0.5rem' }}>
              <span>💧</span>
              <span>Large Bottle</span>
            </div>
            <span style={{ background: '#43a047', color: 'white', padding: '0.3rem 0.8rem', borderRadius: '20px', fontSize: '0.9rem' }}>8 points</span>
          </div>
          <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
            <div style={{ display: 'flex', alignItems: 'center', gap: '0.5rem' }}>
              <span>🥫</span>
              <span>Can</span>
            </div>
            <span style={{ background: '#43a047', color: 'white', padding: '0.3rem 0.8rem', borderRadius: '20px', fontSize: '0.9rem' }}>10 points</span>
          </div>
        </div>
      </div>

      <div className="card" style={{ marginTop: '1.5rem', background: '#fff9e6', borderLeft: '4px solid #ffa726', padding: '1.5rem' }}>
        <div style={{ display: 'flex', alignItems: 'center', gap: '0.5rem', marginBottom: '1rem' }}>
          <span style={{ fontSize: '1.3rem' }}>💡</span>
          <h3 style={{ color: '#f57c00', fontSize: '1.1rem' }}>Important Tips</h3>
        </div>
        <ul style={{ paddingLeft: '1.5rem', lineHeight: 2, color: '#555' }}>
          <li>Make sure materials are clean and dry before depositing</li>
          <li>Points are automatically added to your account after completing the operation</li>
          <li>You can use points to purchase healthy products from the shop</li>
        </ul>
      </div>
    </div>
  );
}
