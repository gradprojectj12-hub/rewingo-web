import 'dotenv/config';
import express from 'express';
import cors from 'cors';
import { createServer } from 'http';
import { connectDB } from './config/db.js';
import { setupIoTWebSocket } from './iot/websocket.js';

import authRoutes from './routes/auth.js';
import userRoutes from './routes/users.js';
import machineRoutes from './routes/machines.js';
import sessionRoutes from './routes/sessions.js';
import adminRoutes from './routes/admin.js';

const app = express();
const httpServer = createServer(app);

connectDB();

// Allow frontend URL when deployed (set FRONTEND_URL in production)
const corsOptions = {
  origin: process.env.FRONTEND_URL || true,
  credentials: true,
};
app.use(cors(corsOptions));
app.use(express.json());

app.use('/api/auth', authRoutes);
app.use('/api/users', userRoutes);
app.use('/api/machines', machineRoutes);
app.use('/api/sessions', sessionRoutes);
app.use('/api/admin', adminRoutes);

app.get('/api/health', (req, res) => {
  res.json({ ok: true, message: 'ReWinGo API + IoT' });
});

setupIoTWebSocket(httpServer);

const PORT = process.env.PORT || 5000;
httpServer.listen(PORT, () => {
  console.log(`Server running on port ${PORT}`);
  console.log(`IoT WebSocket: ws://localhost:${PORT}/iot`);
});
