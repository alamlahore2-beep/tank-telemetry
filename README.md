# 🚀 Tank Telemetry - Real-time Tank Monitoring App

A professional-grade Flutter mobile application for real-time monitoring and telemetry of tank systems with live data visualization, pressure monitoring, and tank level tracking.

## 📋 Features

✅ **Real-time Data Monitoring**
- Tank Pressure (bar)
- Tank Level (%)
- Line Pressure (bar)

✅ **Live Visualization**
- Animated Tank Level Display
- Dynamic Color Changes Based on Levels
- Real-time Sensor Gauges
- Connection Status Indicator

✅ **Backend Infrastructure**
- Node.js + Express API
- MongoDB Database
- WebSocket Real-time Updates
- REST API Endpoints

## 📁 Project Structure

```
tank-telemetry/
├── frontend/              # Flutter Mobile App
│   ├── lib/
│   │   ├── main.dart
│   │   ├── screens/       # UI Screens
│   │   ├── providers/     # State Management
│   │   ├── models/        # Data Models
│   │   └── widgets/       # Reusable Components
│   └── pubspec.yaml       # Dependencies
│
├── backend/               # Node.js Backend
│   ├── server.js          # Main Server
│   ├── package.json       # Dependencies
│   └── .env.example       # Environment Config
│
└── README.md
```

## 🛠️ Setup Instructions

### Backend Setup

1. **Navigate to backend folder**
```bash
cd backend
```

2. **Install dependencies**
```bash
npm install
```

3. **Create .env file**
```bash
cp .env.example .env
```

4. **Configure MongoDB**
Edit `.env` and add your MongoDB connection string:
```
MONGO_URI=mongodb://localhost:27017/tank-telemetry
```

5. **Start Backend Server**
```bash
npm start
# or for development with auto-reload
npm run dev
```

Server will run on `http://localhost:5000`

### Frontend Setup

1. **Navigate to frontend folder**
```bash
cd frontend
```

2. **Get Flutter dependencies**
```bash
flutter pub get
```

3. **Run on Android/iOS**
```bash
# Android
flutter run -d android

# iOS
flutter run -d ios
```

## 🔌 API Endpoints

### GET `/api/latest-data`
Get the latest sensor data

### POST `/api/sensor-data`
Post new sensor data
```json
{
  "tankPressure": 25.5,
  "tankLevel": 75.0,
  "linePressure": 18.5,
  "deviceId": "sensor-01"
}
```

### GET `/api/history`
Get last 50 sensor readings

## 🔌 WebSocket Events

### `sensorUpdate`
Broadcasted when new sensor data is received
```javascript
socket.on('sensorUpdate', (data) => {
  // Handle real-time data update
});
```

## 📊 Data Model

```javascript
{
  _id: ObjectId,
  tankPressure: Number,      // in bar
  tankLevel: Number,         // in percentage (0-100)
  linePressure: Number,      // in bar
  timestamp: Date,           // when data was recorded
  deviceId: String           // sensor device identifier
}
```

## 🎨 UI Components

- **Tank Visualization**: Animated tank with dynamic fill level
- **Sensor Gauges**: Circular progress indicators for each sensor
- **Connection Status**: Real-time server connection indicator
- **Data Display**: Live readings with color coding

## 🔒 Security (Future)

- JWT Authentication
- HTTPS/SSL
- API Rate Limiting
- Database Encryption

## 📱 Supported Devices

- Android 8.0+
- iOS 12.0+

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📝 License

This project is licensed under the ISC License.

## 👨‍💻 Author

Tank Telemetry Team

---

**Last Updated**: 2026-06-24
