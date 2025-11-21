import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'battery_status.dart';
import 'battery_status_method_channel.dart';
import 'enums/battery_state.dart';

abstract class BatteryStatusPlatform extends PlatformInterface {
  /// Constructs a BatteryStatusPlatform.
  BatteryStatusPlatform() : super(token: _token);

  static final Object _token = Object();

  static BatteryStatusPlatform _instance = MethodChannelBatteryStatus();

  /// The default instance of [BatteryStatusPlatform] to use.
  ///
  /// Defaults to [MethodChannelBatteryStatus].
  static BatteryStatusPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [BatteryStatusPlatform] when
  /// they register themselves.
  static set instance(BatteryStatusPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  /// Gets comprehensive battery information.
  Future<BatteryInfo> getBatteryInfo() {
    throw UnimplementedError('getBatteryInfo() has not been implemented.');
  }

  /// Gets the current battery level as a percentage (0-100).
  Future<int?> getBatteryLevel() {
    throw UnimplementedError('getBatteryLevel() has not been implemented.');
  }

  /// Gets the current battery state.
  Future<BatteryState> getBatteryState() {
    throw UnimplementedError('getBatteryState() has not been implemented.');
  }

  /// Checks if the device is currently charging.
  Future<bool> isCharging() {
    throw UnimplementedError('isCharging() has not been implemented.');
  }

  /// Stream of battery state changes.
  /// Emits a new [BatteryInfo] whenever the battery state changes.
  Stream<BatteryInfo> get onBatteryStateChanged {
    throw UnimplementedError('onBatteryStateChanged has not been implemented.');
  }
}
