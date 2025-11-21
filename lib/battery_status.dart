import 'package:battery_status/enums/power_source.dart';

import 'battery_status_platform_interface.dart';
import 'enums/battery_health.dart';
import 'enums/battery_state.dart';

/// Comprehensive battery information.
class BatteryInfo {
  /// Battery level as a percentage (0-100).
  /// Returns null if unavailable.
  final int? batteryLevel;

  /// Current battery state.
  final BatteryState batteryState;

  /// Whether the device is currently charging.
  final bool isCharging;

  /// Current power source.
  final PowerSource powerSource;

  // Android-specific fields

  /// Battery health status (Android only).
  /// Returns null on iOS.
  final BatteryHealth? batteryHealth;

  /// Battery technology (e.g., "Li-ion") (Android only).
  /// Returns null on iOS.
  final String? technology;

  /// Battery temperature in Celsius (Android only).
  /// Returns null on iOS.
  final double? temperature;

  /// Battery voltage in millivolts (Android only).
  /// Returns null on iOS.
  final int? voltage;

  /// Current battery capacity in microampere-hours (Android only).
  /// Returns null on iOS.
  final int? capacity;

  /// Full battery capacity in microampere-hours (Android only).
  /// Returns null on iOS.
  final int? chargeCapacity;

  /// Remaining battery charge in microampere-hours (Android only).
  /// Returns null on iOS.
  final int? chargeCounter;

  /// Remaining battery energy in nanowatt-hours (Android only).
  /// Returns null on iOS.
  final int? energyCounter;

  /// Average battery current in microamperes (Android only).
  /// Positive values indicate charging, negative indicate discharging.
  /// Returns null on iOS.
  final int? currentAverage;

  /// Instantaneous battery current in microamperes (Android only).
  /// Positive values indicate charging, negative indicate discharging.
  /// Returns null on iOS.
  final int? currentNow;

  /// Whether a battery is present (Android only).
  /// Returns null on iOS.
  final bool? isPresent;

  // iOS-specific fields

  /// Whether battery monitoring is enabled (iOS only).
  /// Returns null on Android.
  final bool? isBatteryMonitoringEnabled;

  /// Whether low power mode is enabled (iOS only).
  /// Returns null on Android.
  final bool? isInLowPowerMode;

  const BatteryInfo({
    this.batteryLevel,
    this.batteryState = BatteryState.unknown,
    this.isCharging = false,
    this.powerSource = PowerSource.unknown,
    this.batteryHealth,
    this.technology,
    this.temperature,
    this.voltage,
    this.capacity,
    this.chargeCapacity,
    this.chargeCounter,
    this.energyCounter,
    this.currentAverage,
    this.currentNow,
    this.isPresent,
    this.isBatteryMonitoringEnabled,
    this.isInLowPowerMode,
  });

  /// Creates a [BatteryInfo] from a map of values.
  factory BatteryInfo.fromMap(Map<String, dynamic> map) {
    return BatteryInfo(
      batteryLevel: map['batteryLevel'] as int?,
      batteryState: BatteryState.parse(map['batteryState'] as String?),
      isCharging: map['isCharging'] as bool? ?? false,
      powerSource: PowerSource.parse(map['powerSource'] as String?),
      batteryHealth: BatteryHealth.parse(map['batteryHealth'] as String?),
      technology: map['technology'] as String?,
      temperature: (map['temperature'] as num?)?.toDouble(),
      voltage: map['voltage'] as int?,
      capacity: map['capacity'] as int?,
      chargeCapacity: map['chargeCapacity'] as int?,
      chargeCounter: map['chargeCounter'] as int?,
      energyCounter: map['energyCounter'] as int?,
      currentAverage: map['currentAverage'] as int?,
      currentNow: map['currentNow'] as int?,
      isPresent: map['isPresent'] as bool?,
      isBatteryMonitoringEnabled: map['isBatteryMonitoringEnabled'] as bool?,
      isInLowPowerMode: map['isInLowPowerMode'] as bool?,
    );
  }

  @override
  String toString() {
    return 'BatteryInfo('
        'batteryLevel: $batteryLevel, '
        'batteryState: $batteryState, '
        'isCharging: $isCharging, '
        'powerSource: $powerSource, '
        'batteryHealth: $batteryHealth, '
        'technology: $technology, '
        'temperature: $temperature, '
        'voltage: $voltage, '
        'capacity: $capacity, '
        'chargeCapacity: $chargeCapacity, '
        'chargeCounter: $chargeCounter, '
        'energyCounter: $energyCounter, '
        'currentAverage: $currentAverage, '
        'currentNow: $currentNow, '
        'isPresent: $isPresent, '
        'isBatteryMonitoringEnabled: $isBatteryMonitoringEnabled, '
        'isInLowPowerMode: $isInLowPowerMode'
        ')';
  }
}

/// Main class for accessing battery status information.
class BatteryStatus {
  /// Gets comprehensive battery information.
  Future<BatteryInfo> getBatteryInfo() {
    return BatteryStatusPlatform.instance.getBatteryInfo();
  }

  /// Gets the current battery level as a percentage (0-100).
  Future<int?> getBatteryLevel() {
    return BatteryStatusPlatform.instance.getBatteryLevel();
  }

  /// Gets the current battery state.
  Future<BatteryState> getBatteryState() {
    return BatteryStatusPlatform.instance.getBatteryState();
  }

  /// Checks if the device is currently charging.
  Future<bool> isCharging() {
    return BatteryStatusPlatform.instance.isCharging();
  }

  /// Stream of battery state changes.
  ///
  /// Emits a new [BatteryInfo] whenever the battery state changes.
  /// This is more efficient than polling as it only updates when there's an actual change.
  ///
  /// Example:
  /// ```dart
  /// final batteryStatus = BatteryStatus();
  /// batteryStatus.onBatteryStateChanged.listen((info) {
  ///   print('Battery level: ${info.batteryLevel}%');
  ///   print('Is charging: ${info.isCharging}');
  /// });
  /// ```
  Stream<BatteryInfo> get onBatteryStateChanged {
    return BatteryStatusPlatform.instance.onBatteryStateChanged;
  }
}
