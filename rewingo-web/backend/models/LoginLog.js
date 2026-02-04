import mongoose from 'mongoose';

const loginLogSchema = new mongoose.Schema(
  {
    userId: { type: mongoose.Schema.Types.ObjectId, ref: 'User' },
    email: { type: String },
    userName: { type: String },
    deviceInfo: { type: String },
  },
  { timestamps: true }
);

export default mongoose.model('LoginLog', loginLogSchema);
