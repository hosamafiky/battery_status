import 'package:battery_status/battery_status.dart';
import 'package:battery_status/battery_status_method_channel.dart';
import 'package:battery_status/battery_status_platform_interface.dart';
import 'package:battery_status/enums/battery_state.dart';
import 'package:battery_status/enums/power_source.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockBatteryStatusPlatform with MockPlatformInterfaceMixin implements BatteryStatusPlatform {
  @override
  Future<BatteryInfo> getBatteryInfo() =>
      Future.value(const BatteryInfo(batteryLevel: 80, batteryState: BatteryState.discharging, isCharging: false, powerSource: PowerSource.battery));

  @override
  Future<int?> getBatteryLevel() => Future.value(80);

  @override
  Future<BatteryState> getBatteryState() => Future.value(BatteryState.discharging);

  @override
  Future<bool> isCharging() => Future.value(false);

  @override
  Stream<BatteryInfo> get onBatteryStateChanged =>
      Stream.value(const BatteryInfo(batteryLevel: 80, batteryState: BatteryState.discharging, isCharging: false, powerSource: PowerSource.battery));
}

void main() {
  final BatteryStatusPlatform initialPlatform = BatteryStatusPlatform.instance;

  test('$MethodChannelBatteryStatus is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelBatteryStatus>());
  });
}
