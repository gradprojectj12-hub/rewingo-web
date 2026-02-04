import mongoose from 'mongoose';

const sessionSchema = new mongoose.Schema(
  {
    userId: { type: mongoose.Schema.Types.ObjectId, ref: 'User', required: true },
    machineId: { type: mongoose.Schema.Types.ObjectId, ref: 'Machine' },
    machineIdRef: { type: String },
    pointsEarned: { type: Number, default: 0 },
    status: { type: String, enum: ['active', 'completed'], default: 'active' },
    startedAt: { type: Date, default: Date.now },
    endedAt: { type: Date },
  },
  { timestamps: true }
);

export default mongoose.model('Session', sessionSchema);
