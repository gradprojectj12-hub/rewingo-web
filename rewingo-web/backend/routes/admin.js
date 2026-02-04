import express from 'express';
import User from '../models/User.js';
import LoginLog from '../models/LoginLog.js';
import Session from '../models/Session.js';
import { protect, admin } from '../middleware/auth.js';

const router = express.Router();

router.use(protect);
router.use(admin);

// Stats
router.get('/stats', async (req, res) => {
  try {
    const [totalUsers, totalSessions, loginLogsCount] = await Promise.all([
      User.countDocuments({ role: 'user' }),
      Session.countDocuments({ status: 'completed' }),
      LoginLog.countDocuments(),
    ]);
    const recentLogins = await LoginLog.find({})
      .sort({ createdAt: -1 })
      .limit(20)
      .lean();
    res.json({
      totalUsers,
      totalSessions,
      loginLogsCount,
      recentLogins,
    });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// Login logs
router.get('/login-logs', async (req, res) => {
  try {
    const logs = await LoginLog.find({}).sort({ createdAt: -1 }).limit(100).lean();
    res.json(logs);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

export default router;
