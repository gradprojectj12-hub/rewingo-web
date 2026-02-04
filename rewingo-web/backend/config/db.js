import mongoose from 'mongoose';

export const connectDB = async () => {
  try {
    const conn = await mongoose.connect(process.env.MONGODB_URI);
    console.log(`MongoDB connected: ${conn.connection.host}`);
  } catch (err) {
    const isRefused = /ECONNREFUSED|ETIMEDOUT/.test(err.message);
    console.error('\n--- MongoDB connection error ---');
    console.error(err.message);
    if (isRefused) {
      console.error('\nMongoDB is not running or not reachable.');
      console.error('  • Local: Start MongoDB (e.g. run mongod or start MongoDB service).');
      console.error('  • Cloud: Use MongoDB Atlas and set MONGODB_URI in .env to your Atlas connection string.');
      console.error('---\n');
    }
    process.exit(1);
  }
};
