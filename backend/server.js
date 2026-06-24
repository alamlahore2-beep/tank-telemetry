const express = require('express');
const http = require('http');
const socketIo = require('socket.io');
const mongoose = require('mongoose');
const cors = require('cors');
const bodyParser = require('body-parser');
require('dotenv').config();

const app = express();
const server = http.createServer(app);
const io = socketIo(server, {
  cors: {
    origin: process.env.CORS_ORIGIN || '*',
    methods: ['GET', 'POST']
  }
});

// Middleware
app.use(cors());
app.use(bodyParser.json());
app.use(bodyParser.urlencoded({ extended: true }));

// MongoDB Connection
mongoose.connect(process.env.MONGO_URI || 'mongodb://localhost:27017/tank-telemetry')
  .then(() => console.log('✅ MongoDB Connected'))
  .catch(err => console.log('❌ MongoDB Error:', err));

// Schema
const sensorDataSchema = new mongoose.Schema({
  tankPressure: { type: Number, required: true },
  tankLevel: { type: Number, required: true },
  linePressure: { type: Number, required: true },
  timestamp: { type: Date, default: Date.now },
  deviceId: { type: String, default: 'sensor-01' }
});

const SensorData = mongoose.model('SensorData', sensorDataSchema);

// REST API Routes
app.get('/', (req, res) => {
  res.json({ message: '🚀 Tank Telemetry Backend Running' });
});

app.get('/api/latest-data', async (req, res) => {
  try {
    const data = await SensorData.findOne().sort({ timestamp: -1 });
    res.json(data || { message: 'No data available' });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

app.post('/api/sensor-data', async (req, res) => {
  try {
    const { tankPressure, tankLevel, linePressure, deviceId } = req.body;
    
    const newData = new SensorData({
      tankPressure,
      tankLevel,
      linePressure,
      deviceId
    });
    
    await newData.save();
    io.emit('sensorUpdate', newData); // Broadcast to all connected clients
    res.json({ success: true, data: newData });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

app.get('/api/history', async (req, res) => {
  try {
    const data = await SensorData.find().sort({ timestamp: -1 }).limit(50);
    res.json(data);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// WebSocket Connection
io.on('connection', (socket) => {
  console.log('✅ Client Connected:', socket.id);
  
  socket.on('disconnect', () => {
    console.log('❌ Client Disconnected:', socket.id);
  });
});

const PORT = process.env.PORT || 5000;
server.listen(PORT, () => {
  console.log(`🔥 Server running on http://localhost:${PORT}`);
});
