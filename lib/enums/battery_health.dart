/// Represents the battery health status (Android only).
enum BatteryHealth {
  /// Battery health is good.
  good,

  /// Battery is overheating.
  overheat,

  /// Battery is dead.
  dead,

  /// Battery has over voltage.
  overVoltage,

  /// Battery is cold.
  cold,

  /// Battery health is unspecified or failed.
  unspecified,

  /// Battery health is unknown.
  unknown;

  /// Parses a string into a [BatteryHealth] enum value.
  ///
  /// Returns [BatteryHealth.unspecified] if the string does not match any known health status.
  static BatteryHealth parse(String? healthString) {
    if (healthString == null) {
      return BatteryHealth.unspecified;
    }
    return BatteryHealth.values.firstWhere((health) => health.name == healthString.toLowerCase(), orElse: () => BatteryHealth.unspecified);
  }

  String get label {
    switch (this) {
      case BatteryHealth.good:
        return 'Good';
      case BatteryHealth.overheat:
        return 'Overheat';
      case BatteryHealth.dead:
        return 'Dead';
      case BatteryHealth.overVoltage:
        return 'Over Voltage';
      case BatteryHealth.cold:
        return 'Cold';
      case BatteryHealth.unspecified:
        return 'Unspecified';
      case BatteryHealth.unknown:
        return 'Unknown';
    }
  }
}
