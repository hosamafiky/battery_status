# battery_status

A comprehensive Flutter plugin for retrieving detailed battery information on Android and iOS platforms.

## Features

This plugin provides access to all available battery data on both Android and iOS:

### Common Data (Android & iOS)
- ✅ Battery level (percentage)
- ✅ Battery state (charging, discharging, full, not charging, unknown)
- ✅ Charging status
- ✅ Power source (AC, USB, wireless, battery)

### Android-Specific Data
- ✅ Battery health (good, overheat, dead, over voltage, cold, etc.)
- ✅ Battery technology (e.g., "Li-ion")
- ✅ Battery temperature (in Celsius)
- ✅ Battery voltage (in millivolts)
- ✅ Current battery capacity
- ✅ Charge counter (in microampere-hours)
- ✅ Energy counter (in nanowatt-hours)
- ✅ Average current (in microamperes)
- ✅ Instantaneous current (in microamperes)
- ✅ Battery present status

### iOS-Specific Data
- ✅ Battery monitoring enabled status
- ✅ Low power mode status

## Installation

Add this to your package's `pubspec.yaml` file:

```yaml
dependencies:
  battery_status: ^0.0.1
```

## Usage

### Get Comprehensive Battery Information

```dart
import 'package:battery_status/battery_status.dart';

final batteryStatus = BatteryStatus();

// Get all battery information at once
BatteryInfo info = await batteryStatus.getBatteryInfo();

print('Battery Level: ${info.batteryLevel}%');
print('Battery State: ${info.batteryState}');
print('Is Charging: ${info.isCharging}');
print('Power Source: ${info.powerSource}');

// Android-specific data
if (info.temperature != null) {
  print('Temperature: ${info.temperature}°C');
}
if (info.voltage != null) {
  print('Voltage: ${info.voltage} mV');
}

// iOS-specific data
if (info.isInLowPowerMode != null) {
  print('Low Power Mode: ${info.isInLowPowerMode}');
}
```

### Get Specific Battery Properties

```dart
// Get just the battery level
int? level = await batteryStatus.getBatteryLevel();
print('Battery Level: $level%');

// Get just the battery state
BatteryState state = await batteryStatus.getBatteryState();
print('Battery State: $state');

// Check if charging
bool charging = await batteryStatus.isCharging();
print('Is Charging: $charging');
```

### Listen to Battery State Changes (Stream)

The plugin provides a stream for real-time battery updates, which is more efficient than polling:

```dart
import 'package:battery_status/battery_status.dart';
import 'dart:async';

final batteryStatus = BatteryStatus();
StreamSubscription<BatteryInfo>? subscription;

// Subscribe to battery state changes
subscription = batteryStatus.onBatteryStateChanged.listen((info) {
  print('Battery updated!');
  print('Level: ${info.batteryLevel}%');
  print('State: ${info.batteryState}');
  print('Charging: ${info.isCharging}');
  
  if (info.batteryLevel != null && info.batteryLevel! < 20 && !info.isCharging) {
    print('⚠️ Low battery warning!');
  }
});

// Cancel subscription when done
subscription?.cancel();
```

**Benefits of using the stream:**
- ✅ Real-time updates when battery state actually changes
- ✅ More efficient than polling (no unnecessary battery drain)
- ✅ Automatic updates when plugging/unplugging charger
- ✅ Immediate notification of battery level changes
- ✅ Captures **ALL** battery-related changes:
  - Android: Level, state, health, temperature, voltage, current, etc.
  - iOS: Level, state, charging status, low power mode changes

### BatteryInfo Class

The `BatteryInfo` class contains all battery information:

```dart
class BatteryInfo {
  final int? batteryLevel;              // 0-100
  final BatteryState batteryState;      // charging, discharging, full, notCharging, unknown
  final bool isCharging;
  final PowerSource powerSource;        // ac, usb, wireless, battery, unknown
  
  // Android-specific
  final BatteryHealth? batteryHealth;   // good, overheat, dead, overVoltage, cold, etc.
  final String? technology;             // e.g., "Li-ion"
  final double? temperature;            // in Celsius
  final int? voltage;                   // in millivolts
  final int? capacity;                  // percentage
  final int? chargeCapacity;            // in microampere-hours
  final int? chargeCounter;             // in microampere-hours
  final int? energyCounter;             // in nanowatt-hours
  final int? currentAverage;            // in microamperes
  final int? currentNow;                // in microamperes
  final bool? isPresent;
  
  // iOS-specific
  final bool? isBatteryMonitoringEnabled;
  final bool? isInLowPowerMode;
}
```

### Enums

**BatteryState:**
- `charging` - Battery is charging
- `discharging` - Battery is in use
- `full` - Battery is full
- `notCharging` - Connected to power but not charging
- `unknown` - State is unknown

**PowerSource:**
- `ac` - AC charger
- `usb` - USB charging
- `wireless` - Wireless charging
- `battery` - Running on battery
- `unknown` - Unknown source

**BatteryHealth** (Android only):
- `good` - Battery health is good
- `overheat` - Battery is overheating
- `dead` - Battery is dead
- `overVoltage` - Battery has over voltage
- `cold` - Battery is cold
- `unspecified` - Battery health is unspecified
- `unknown` - Battery health is unknown

## Example

Check out the [example app](example/lib/main.dart) for a complete implementation with a beautiful Material Design UI that displays all battery information with real-time updates.

## Permissions

**Good news!** This plugin does not require any special permissions on either platform.

### Android
No permissions needed in `AndroidManifest.xml`. Battery information is freely available through Android's `BatteryManager` API without requiring any runtime or manifest permissions.

### iOS
No permissions needed in `Info.plist`. Battery monitoring is available through `UIDevice.current` and doesn't require any usage descriptions or special entitlements.

## Platform Support

| Platform | Supported |
|----------|-----------|
| Android  | ✅        |
| iOS      | ✅        |
| Web      | ❌        |
| macOS    | ❌        |
| Windows  | ❌        |
| Linux    | ❌        |

## Platform-Specific Notes

### Android
- All battery data is available on Android API 21 (Lollipop) and above
- Some advanced metrics (like energy counter) require Android API 28 (Pie) and above
- The `chargeCounter` and `currentNow` values are in microamperes (µA)
- Temperature is automatically converted from the Android raw value (tenths of a degree) to Celsius

### iOS
- iOS provides limited battery information compared to Android
- Battery monitoring is automatically enabled when you use this plugin
- Low power mode detection requires iOS 9.0 or later
- iOS doesn't provide detailed power source information (defaults to "ac" when charging)

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is licensed under the MIT License - see the LICENSE file for details.
