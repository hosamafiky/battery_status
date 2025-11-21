import 'dart:async';

import 'package:battery_status/battery_status.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Battery Status Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.green), useMaterial3: true),
      darkTheme: ThemeData.dark(useMaterial3: true),
      home: const BatteryStatusPage(),
    );
  }
}

class BatteryStatusPage extends StatefulWidget {
  const BatteryStatusPage({super.key});

  @override
  State<BatteryStatusPage> createState() => _BatteryStatusPageState();
}

class _BatteryStatusPageState extends State<BatteryStatusPage> {
  final _batteryStatusPlugin = BatteryStatus();
  BatteryInfo? _batteryInfo;
  String? _error;
  StreamSubscription<BatteryInfo>? _subscription;

  @override
  void initState() {
    super.initState();
    // Subscribe to battery state changes - stream provides initial state automatically
    _subscription = _batteryStatusPlugin.onBatteryStateChanged.listen(
      (info) {
        if (!mounted) return;
        setState(() {
          _batteryInfo = info;
          _error = null;
        });
      },
      onError: (error) {
        if (!mounted) return;
        setState(() {
          _error = 'Stream error: $error';
        });
      },
    );
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Battery Status'),
        // Removed refresh button - stream updates automatically
      ),
      body: _error != null
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 48, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(_error!, style: const TextStyle(color: Colors.red)),
                  const SizedBox(height: 16),
                  const Text('Stream will retry automatically', style: TextStyle(fontSize: 12)),
                ],
              ),
            )
          : _batteryInfo == null
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [CircularProgressIndicator(), SizedBox(height: 16), Text('Waiting for battery data...')],
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildBatteryLevelCard(),
                const SizedBox(height: 16),
                _buildCommonInfoCard(),
                if (_batteryInfo!.technology != null || _batteryInfo!.temperature != null || _batteryInfo!.voltage != null) ...[
                  const SizedBox(height: 16),
                  _buildAndroidInfoCard(),
                ],
                if (_batteryInfo!.isBatteryMonitoringEnabled != null || _batteryInfo!.isInLowPowerMode != null) ...[
                  const SizedBox(height: 16),
                  _buildIOSInfoCard(),
                ],
              ],
            ),
    );
  }

  Widget _buildBatteryLevelCard() {
    final level = _batteryInfo!.batteryLevel ?? 0;
    final isCharging = _batteryInfo!.isCharging;

    Color getColor() {
      if (isCharging || level > 50) return Colors.green;
      if (level > 20) return Colors.orange;
      return Colors.red;
    }

    IconData getIcon() {
      if (isCharging) {
        return Icons.battery_charging_full;
      } else {
        if (level >= 90) return Icons.battery_full;
        if (level >= 60) return Icons.battery_5_bar;
        if (level >= 30) return Icons.battery_3_bar;
        if (level >= 10) return Icons.battery_2_bar;
        return Icons.battery_0_bar;
      }
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Icon(getIcon(), size: 80, color: getColor()),
            const SizedBox(height: 16),
            Text(
              _batteryInfo!.batteryLevel != null ? '${_batteryInfo!.batteryLevel}%' : 'Unknown',
              style: Theme.of(context).textTheme.displayLarge?.copyWith(color: getColor(), fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(_batteryInfo!.batteryState.label, style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
      ),
    );
  }

  Widget _buildCommonInfoCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Common Information', style: Theme.of(context).textTheme.titleLarge),
            const Divider(),
            _buildInfoRow('Battery State', _batteryInfo!.batteryState.label),
            _buildInfoRow('Charging', _batteryInfo!.isCharging ? 'Yes' : 'No'),
            _buildInfoRow('Power Source', _batteryInfo!.powerSource.label),
          ],
        ),
      ),
    );
  }

  Widget _buildAndroidInfoCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Android-Specific Information', style: Theme.of(context).textTheme.titleLarge),
            const Divider(),
            if (_batteryInfo!.batteryHealth != null) _buildInfoRow('Health', _batteryInfo!.batteryHealth!.label),
            if (_batteryInfo!.technology != null) _buildInfoRow('Technology', _batteryInfo!.technology!),
            if (_batteryInfo!.temperature != null) _buildInfoRow('Temperature', '${_batteryInfo!.temperature!.toStringAsFixed(1)}°C'),
            if (_batteryInfo!.voltage != null) _buildInfoRow('Voltage', '${_batteryInfo!.voltage} mV'),
            if (_batteryInfo!.capacity != null) _buildInfoRow('Capacity', '${_batteryInfo!.capacity}%'),
            if (_batteryInfo!.chargeCounter != null) _buildInfoRow('Charge Counter', '${_batteryInfo!.chargeCounter} µAh'),
            if (_batteryInfo!.chargeCapacity != null) _buildInfoRow('Charge Capacity', '${_batteryInfo!.chargeCapacity} µAh'),
            if (_batteryInfo!.currentNow != null) _buildInfoRow('Current Now', '${_batteryInfo!.currentNow} µA'),
            if (_batteryInfo!.currentAverage != null) _buildInfoRow('Current Average', '${_batteryInfo!.currentAverage} µA'),
            if (_batteryInfo!.energyCounter != null) _buildInfoRow('Energy Counter', '${_batteryInfo!.energyCounter} nWh'),
            if (_batteryInfo!.isPresent != null) _buildInfoRow('Battery Present', _batteryInfo!.isPresent! ? 'Yes' : 'No'),
          ],
        ),
      ),
    );
  }

  Widget _buildIOSInfoCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('iOS-Specific Information', style: Theme.of(context).textTheme.titleLarge),
            const Divider(),
            if (_batteryInfo!.isBatteryMonitoringEnabled != null)
              _buildInfoRow('Battery Monitoring', _batteryInfo!.isBatteryMonitoringEnabled! ? 'Enabled' : 'Disabled'),
            if (_batteryInfo!.isInLowPowerMode != null) _buildInfoRow('Low Power Mode', _batteryInfo!.isInLowPowerMode! ? 'Enabled' : 'Disabled'),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: TextStyle(color: Colors.grey[600]),
            ),
          ),
        ],
      ),
    );
  }
}
