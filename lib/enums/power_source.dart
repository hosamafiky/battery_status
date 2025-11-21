/// Represents the power source type.
enum PowerSource {
  /// Powered by AC charger.
  ac,

  /// Powered by USB.
  usb,

  /// Powered by wireless charger.
  wireless,

  /// Running on battery.
  battery,

  /// Power source is unknown.
  unknown;

  /// Parses a string into a [PowerSource] enum value.
  ///
  /// Returns [PowerSource.unknown] if the string does not match any known power source.
  static PowerSource parse(String? sourceString) {
    if (sourceString == null) {
      return PowerSource.unknown;
    }
    return PowerSource.values.firstWhere((source) => source.name == sourceString.toLowerCase(), orElse: () => PowerSource.unknown);
  }

  String get label {
    switch (this) {
      case PowerSource.ac:
        return 'AC Adapter';
      case PowerSource.usb:
        return 'USB';
      case PowerSource.wireless:
        return 'Wireless';
      case PowerSource.battery:
        return 'Battery';
      case PowerSource.unknown:
        return 'Unknown';
    }
  }
}
