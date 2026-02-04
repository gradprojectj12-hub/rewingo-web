import express from 'express';
import User from '../models/User.js';
import { protect, admin } from '../middleware/auth.js';

const router = express.Router();

router.use(protect);

// Get current user profile
router.get('/profile', async (req, res) => {
  try {
    const user = await User.findById(req.user._id).select('-password');
    res.json(user);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// Update points (e.g. after recycling session - or admin)
router.patch('/points', async (req, res) => {
  try {
    const { points } = req.body;
    const user = await User.findById(req.user._id);
    if (typeof points !== 'number') return res.status(400).json({ message: 'Invalid points' });
    user.points = Math.max(0, points);
    await user.save();
    res.json({ points: user.points });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// Admin: list all users
router.get('/', admin, async (req, res) => {
  try {
    const users = await User.find({}).select('-password').sort({ createdAt: -1 });
    res.json(users);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// Admin: update user points
router.patch('/:id/points', admin, async (req, res) => {
  try {
    const user = await User.findById(req.params.id);
    if (!user) return res.status(404).json({ message: 'User not found' });
    const { points } = req.body;
    if (typeof points === 'number') user.points = Math.max(0, points);
    await user.save();
    res.json(user);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

export default router;
