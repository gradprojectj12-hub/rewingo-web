import express from 'express';
import Machine from '../models/Machine.js';
import { protect, admin } from '../middleware/auth.js';

const router = express.Router();

// Public: get all machines (for map/locations)
router.get('/', async (req, res) => {
  try {
    const machines = await Machine.find({}).sort({ name: 1 });
    res.json(machines);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// Public: get single machine
router.get('/:id', async (req, res) => {
  try {
    const machine = await Machine.findById(req.params.id);
    if (!machine) return res.status(404).json({ message: 'Machine not found' });
    res.json(machine);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// Admin: create machine (IoT registration)
router.post('/', protect, admin, async (req, res) => {
  try {
    const machine = await Machine.create(req.body);
    res.status(201).json(machine);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// Admin: update machine
router.put('/:id', protect, admin, async (req, res) => {
  try {
    const machine = await Machine.findByIdAndUpdate(
      req.params.id,
      req.body,
      { new: true }
    );
    if (!machine) return res.status(404).json({ message: 'Machine not found' });
    res.json(machine);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// IoT / WebSocket will call this to report status (or use PATCH with API key in production)
router.patch('/:machineId/status', async (req, res) => {
  try {
    const { machineId } = req.params;
    const { status } = req.body;
    const machine = await Machine.findOneAndUpdate(
      { machineId },
      { status: status || 'online', lastSeen: new Date() },
      { new: true }
    );
    if (!machine) return res.status(404).json({ message: 'Machine not found' });
    res.json(machine);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

export default router;
