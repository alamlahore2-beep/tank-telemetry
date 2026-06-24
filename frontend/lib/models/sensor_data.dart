class SensorData {
  final double tankPressure;
  final double tankLevel;
  final double linePressure;
  final DateTime timestamp;
  final String deviceId;

  SensorData({
    required this.tankPressure,
    required this.tankLevel,
    required this.linePressure,
    required this.timestamp,
    required this.deviceId,
  });

  factory SensorData.fromJson(Map<String, dynamic> json) {
    return SensorData(
      tankPressure: (json['tankPressure'] as num).toDouble(),
      tankLevel: (json['tankLevel'] as num).toDouble(),
      linePressure: (json['linePressure'] as num).toDouble(),
      timestamp: DateTime.parse(json['timestamp'] as String),
      deviceId: json['deviceId'] as String? ?? 'unknown',
    );
  }

  Map<String, dynamic> toJson() => {
    'tankPressure': tankPressure,
    'tankLevel': tankLevel,
    'linePressure': linePressure,
    'timestamp': timestamp.toIso8601String(),
    'deviceId': deviceId,
  };
}
