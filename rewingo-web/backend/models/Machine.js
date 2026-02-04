import mongoose from 'mongoose';

const machineSchema = new mongoose.Schema(
  {
    name: { type: String, required: true },
    location: { type: String, required: true },
    machineId: { type: String, required: true, unique: true },
    status: {
      type: String,
      enum: ['online', 'offline', 'maintenance', 'busy'],
      default: 'offline',
    },
    lastSeen: { type: Date },
    latitude: { type: Number },
    longitude: { type: Number },
    metadata: { type: mongoose.Schema.Types.Mixed },
  },
  { timestamps: true }
);

export default mongoose.model('Machine', machineSchema);
