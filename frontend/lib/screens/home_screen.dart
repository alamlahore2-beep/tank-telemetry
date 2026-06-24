import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/sensor_provider.dart';
import '../widgets/tank_visualization.dart';
import '../widgets/sensor_gauge.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Simulate data for demo (remove when real data comes)
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        _simulateData();
      }
    });
  }

  void _simulateData() {
    final provider = context.read<SensorProvider>();
    provider.simulateData();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) _simulateData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🚀 Tank Telemetry Monitor'),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Connection Status
              Consumer<SensorProvider>(
                builder: (context, provider, _) {
                  return Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: provider.isConnected ? Colors.green : Colors.red,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          provider.isConnected ? Icons.check_circle : Icons.error,
                          color: Colors.white,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          provider.isConnected ? 'Connected' : 'Disconnected',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),
              // Tank Visualization
              const TankVisualization(),
              const SizedBox(height: 30),
              // Sensor Gauges
              const Text(
                'Real-time Sensor Data',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Consumer<SensorProvider>(
                builder: (context, provider, _) {
                  if (provider.currentData == null) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  return GridView.count(
                    crossAxisCount: 3,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    children: [
                      SensorGauge(
                        label: 'Tank Pressure',
                        value: provider.currentData!.tankPressure,
                        unit: 'bar',
                        maxValue: 50,
                        color: Colors.blue,
                      ),
                      SensorGauge(
                        label: 'Tank Level',
                        value: provider.currentData!.tankLevel,
                        unit: '%',
                        maxValue: 100,
                        color: Colors.green,
                      ),
                      SensorGauge(
                        label: 'Line Pressure',
                        value: provider.currentData!.linePressure,
                        unit: 'bar',
                        maxValue: 50,
                        color: Colors.orange,
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
