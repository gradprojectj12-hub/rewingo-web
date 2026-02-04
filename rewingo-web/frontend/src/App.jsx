import { Routes, Route, Navigate } from 'react-router-dom';
import { useAuth } from './context/AuthContext';
import Layout from './components/Layout';
import Login from './pages/Login';
import Register from './pages/Register';
import Dashboard from './pages/Dashboard';
import Machines from './pages/Machines';
import Sessions from './pages/Sessions';
import Products from './pages/Products';
import Reference from './pages/Reference';
import Settings from './pages/Settings';
import AdminDashboard from './pages/AdminDashboard';
import AdminUsers from './pages/AdminUsers';
import AdminLoginLogs from './pages/AdminLoginLogs';

function PrivateRoute({ children, admin }) {
  const { user, loading } = useAuth();
  if (loading) return <div className="container">Loading...</div>;
  if (!user) return <Navigate to="/login" replace />;
  if (admin && user.role !== 'admin') return <Navigate to="/" replace />;
  return children;
}

export default function App() {
  return (
    <Routes>
      <Route path="/login" element={<Login />} />
      <Route path="/register" element={<Register />} />
      <Route path="/" element={<Layout />}>
        <Route index element={<PrivateRoute><Dashboard /></PrivateRoute>} />
        <Route path="machines" element={<PrivateRoute><Machines /></PrivateRoute>} />
        <Route path="sessions" element={<PrivateRoute><Sessions /></PrivateRoute>} />
        <Route path="products" element={<PrivateRoute><Products /></PrivateRoute>} />
        <Route path="reference" element={<PrivateRoute><Reference /></PrivateRoute>} />
        <Route path="settings" element={<PrivateRoute><Settings /></PrivateRoute>} />
        <Route path="admin" element={<PrivateRoute admin><AdminDashboard /></PrivateRoute>} />
        <Route path="admin/users" element={<PrivateRoute admin><AdminUsers /></PrivateRoute>} />
        <Route path="admin/logs" element={<PrivateRoute admin><AdminLoginLogs /></PrivateRoute>} />
      </Route>
      <Route path="*" element={<Navigate to="/" replace />} />
    </Routes>
  );
}
