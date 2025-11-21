import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'battery_status.dart';
import 'battery_status_platform_interface.dart';
import 'enums/battery_state.dart';

/// An implementation of [BatteryStatusPlatform] that uses method channels.
class MethodChannelBatteryStatus extends BatteryStatusPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('battery_status');

  /// The event channel used to receive battery status updates.
  @visibleForTesting
  final eventChannel = const EventChannel('battery_status/events');

  Stream<BatteryInfo>? _onBatteryStateChanged;

  @override
  Stream<BatteryInfo> get onBatteryStateChanged {
    _onBatteryStateChanged ??= eventChannel.receiveBroadcastStream().map((dynamic event) => BatteryInfo.fromMap(Map<String, dynamic>.from(event as Map)));
    return _onBatteryStateChanged!;
  }

  @override
  Future<BatteryInfo> getBatteryInfo() async {
    final Map<dynamic, dynamic>? result = await methodChannel.invokeMethod('getBatteryInfo');

    if (result == null) {
      return const BatteryInfo();
    }

    return BatteryInfo.fromMap(Map<String, dynamic>.from(result));
  }

  @override
  Future<int?> getBatteryLevel() async {
    final int? level = await methodChannel.invokeMethod<int>('getBatteryLevel');
    return level;
  }

  @override
  Future<BatteryState> getBatteryState() async {
    final String? state = await methodChannel.invokeMethod<String>('getBatteryState');
    return BatteryState.parse(state);
  }

  @override
  Future<bool> isCharging() async {
    final bool? charging = await methodChannel.invokeMethod<bool>('isCharging');
    return charging ?? false;
  }
}
