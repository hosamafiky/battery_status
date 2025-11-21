/// Represents the current state of the battery.
enum BatteryState {
  /// Battery is charging.
  charging,

  /// Battery is discharging (in use).
  discharging,

  /// Battery is full.
  full,

  /// Battery is connected to power but not charging.
  notCharging,

  /// Battery state is unknown.
  unknown;

  /// Parses a string into a [BatteryState] enum value.
  ///
  /// Returns [BatteryState.unknown] if the string does not match any known battery state.
  static BatteryState parse(String? stateString) {
    if (stateString == null) {
      return BatteryState.unknown;
    }
    return BatteryState.values.firstWhere((state) => state.name == stateString.toLowerCase(), orElse: () => BatteryState.unknown);
  }

  /// Returns a human-readable label for the battery state.
  String get label {
    switch (this) {
      case BatteryState.charging:
        return 'Charging';
      case BatteryState.discharging:
        return 'Discharging';
      case BatteryState.full:
        return 'Full';
      case BatteryState.notCharging:
        return 'Not Charging';
      case BatteryState.unknown:
        return 'Unknown';
    }
  }
}
