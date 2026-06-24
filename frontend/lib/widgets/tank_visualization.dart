import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/sensor_provider.dart';

class TankVisualization extends StatelessWidget {
  const TankVisualization({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<SensorProvider>(
      builder: (context, provider, _) {
        final tankLevel = provider.currentData?.tankLevel ?? 0;
        final tankPressure = provider.currentData?.tankPressure ?? 0;
        final linePressure = provider.currentData?.linePressure ?? 0;

        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.grey[900],
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.blue, width: 2),
          ),
          child: Column(
            children: [
              const Text(
                '🗑️ Tank Visualization',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              const SizedBox(height: 20),
              // Tank Container
              Container(
                height: 300,
                width: 150,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.blue, width: 3),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Stack(
                  children: [
                    // Water Level
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        height: (tankLevel / 100) * 300,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: tankLevel > 80
                              ? Colors.green
                              : tankLevel > 50
                                  ? Colors.blue
                                  : Colors.orange,
                          borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(5),
                            bottomRight: Radius.circular(5),
                          ),
                        ),
                      ),
                    ),
                    // Level Percentage
                    Center(
                      child: Text(
                        '${tankLevel.toStringAsFixed(1)}%',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // Pressure Info
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _InfoBox(
                    icon: '⬆️',
                    label: 'Tank Pressure',
                    value: '${tankPressure.toStringAsFixed(1)} bar',
                  ),
                  _InfoBox(
                    icon: '➡️',
                    label: 'Line Pressure',
                    value: '${linePressure.toStringAsFixed(1)} bar',
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _InfoBox extends StatelessWidget {
  final String icon;
  final String label;
  final String value;

  const _InfoBox({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[800],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(
            icon,
            style: const TextStyle(fontSize: 24),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: Colors.grey,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.cyan,
            ),
          ),
        ],
      ),
    );
  }
}
