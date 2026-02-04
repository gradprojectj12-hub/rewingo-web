import express from 'express';
import Session from '../models/Session.js';
import User from '../models/User.js';
import { protect, admin } from '../middleware/auth.js';

const router = express.Router();

router.use(protect);

// Start a recycling session (from app or IoT)
router.post('/', async (req, res) => {
  try {
    const { machineIdRef, machineId } = req.body;
    const session = await Session.create({
      userId: req.user._id,
      machineId: machineId || undefined,
      machineIdRef: machineIdRef || undefined,
      status: 'active',
    });
    res.status(201).json(session);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// End session and add points (called by IoT or app)
router.patch('/:id/complete', async (req, res) => {
  try {
    const session = await Session.findOne({
      _id: req.params.id,
      userId: req.user._id,
    });
    if (!session) return res.status(404).json({ message: 'Session not found' });
    const { pointsEarned = 0 } = req.body;
    session.status = 'completed';
    session.endedAt = new Date();
    session.pointsEarned = pointsEarned;
    await session.save();
    const user = await User.findById(req.user._id);
    user.points += pointsEarned;
    await user.save();
    res.json({ session, points: user.points });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// My sessions
router.get('/me', async (req, res) => {
  try {
    const sessions = await Session.find({ userId: req.user._id })
      .sort({ startedAt: -1 })
      .limit(50)
      .populate('machineId', 'name location status');
    res.json(sessions);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// Admin: all sessions
router.get('/all', admin, async (req, res) => {
  try {
    const sessions = await Session.find({})
      .sort({ startedAt: -1 })
      .limit(100)
      .populate('userId', 'firstName lastName email')
      .populate('machineId', 'name location');
    res.json(sessions);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

export default router;
