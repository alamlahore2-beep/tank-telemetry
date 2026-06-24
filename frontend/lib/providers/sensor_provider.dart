import 'package:flutter/foundation.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import '../models/sensor_data.dart';

class SensorProvider extends ChangeNotifier {
  SensorData? _currentData;
  List<SensorData> _history = [];
  bool _isConnected = false;
  late IO.Socket _socket;

  SensorData? get currentData => _currentData;
  List<SensorData> get history => _history;
  bool get isConnected => _isConnected;

  SensorProvider() {
    _initializeSocket();
  }

  void _initializeSocket() {
    _socket = IO.io(
      'http://localhost:5000',
      IO.SocketIoClientOptions(
        reconnection: true,
        reconnectionDelay: const Duration(seconds: 1),
        reconnectionDelayMax: const Duration(seconds: 5),
        reconnectionAttempts: 100000,
      ),
    );

    _socket.on('connect', (_) {
      _isConnected = true;
      print('✅ Connected to server');
      notifyListeners();
    });

    _socket.on('sensorUpdate', (data) {
      _currentData = SensorData.fromJson(data);
      _history.insert(0, _currentData!);
      if (_history.length > 100) _history.removeLast();
      notifyListeners();
    });

    _socket.on('disconnect', (_) {
      _isConnected = false;
      print('❌ Disconnected from server');
      notifyListeners();
    });
  }

  void simulateData() {
    _currentData = SensorData(
      tankPressure: 25.5 + (DateTime.now().second % 10),
      tankLevel: 75.0 + (DateTime.now().microsecond % 10),
      linePressure: 18.5 + (DateTime.now().millisecond % 5),
      timestamp: DateTime.now(),
      deviceId: 'sensor-01',
    );
    _history.insert(0, _currentData!);
    if (_history.length > 100) _history.removeLast();
    notifyListeners();
  }

  @override
  void dispose() {
    _socket.disconnect();
    super.dispose();
  }
}
