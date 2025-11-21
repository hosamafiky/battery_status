import Flutter
import UIKit

public class BatteryStatusPlugin: NSObject, FlutterPlugin, FlutterStreamHandler {
  private var eventSink: FlutterEventSink?
  
  public static func register(with registrar: FlutterPluginRegistrar) {
    let methodChannel = FlutterMethodChannel(name: "battery_status", binaryMessenger: registrar.messenger())
    let eventChannel = FlutterEventChannel(name: "battery_status/events", binaryMessenger: registrar.messenger())
    
    let instance = BatteryStatusPlugin()
    registrar.addMethodCallDelegate(instance, channel: methodChannel)
    eventChannel.setStreamHandler(instance)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    // Enable battery monitoring
    UIDevice.current.isBatteryMonitoringEnabled = true
    
    switch call.method {
    case "getBatteryInfo":
      result(getBatteryInfo())
    case "getBatteryLevel":
      result(getBatteryLevel())
    case "getBatteryState":
      result(getBatteryState())
    case "isCharging":
      result(isCharging())
    default:
      result(FlutterMethodNotImplemented)
    }
  }
  
  // FlutterStreamHandler implementation
  public func onListen(withArguments arguments: Any?, eventSink events: @escaping FlutterEventSink) -> FlutterError? {
    self.eventSink = events
    
    // Enable battery monitoring
    UIDevice.current.isBatteryMonitoringEnabled = true
    
    // Add observers for ALL battery-related state changes
    
    // Primary battery notifications
    NotificationCenter.default.addObserver(
      self,
      selector: #selector(batteryDidChange),
      name: UIDevice.batteryStateDidChangeNotification,
      object: nil
    )
    
    NotificationCenter.default.addObserver(
      self,
      selector: #selector(batteryDidChange),
      name: UIDevice.batteryLevelDidChangeNotification,
      object: nil
    )
    
    // Low power mode changes (iOS 9.0+)
    if #available(iOS 9.0, *) {
      NotificationCenter.default.addObserver(
        self,
        selector: #selector(batteryDidChange),
        name: NSNotification.Name.NSProcessInfoPowerStateDidChange,
        object: nil
      )
    }
    
    // Send initial battery state
    events(getBatteryInfo())
    
    return nil
  }
  
  public func onCancel(withArguments arguments: Any?) -> FlutterError? {
    NotificationCenter.default.removeObserver(self)
    eventSink = nil
    return nil
  }
  
  // Unified handler for all battery changes
  @objc private func batteryDidChange(notification: NSNotification) {
    eventSink?(getBatteryInfo())
  }
  
  private func getBatteryInfo() -> [String: Any?] {
    var info = [String: Any?]()
    
    // Common fields
    info["batteryLevel"] = getBatteryLevel()
    info["batteryState"] = getBatteryState()
    info["isCharging"] = isCharging()
    info["powerSource"] = getPowerSource()
    
    // iOS-specific fields
    info["isBatteryMonitoringEnabled"] = UIDevice.current.isBatteryMonitoringEnabled
    
    // Low power mode (iOS 9.0+)
    if #available(iOS 9.0, *) {
      info["isInLowPowerMode"] = ProcessInfo.processInfo.isLowPowerModeEnabled
    }
    
    return info
  }
  
  private func getBatteryLevel() -> Int? {
    let level = UIDevice.current.batteryLevel
    if level < 0 {
      // Battery level is unknown
      return nil
    }
    return Int(level * 100)
  }
  
  private func getBatteryState() -> String {
    switch UIDevice.current.batteryState {
    case .charging:
      return "charging"
    case .full:
      return "full"
    case .unplugged:
      return "discharging"
    case .unknown:
      return "unknown"
    @unknown default:
      return "unknown"
    }
  }
  
  private func isCharging() -> Bool {
    let state = UIDevice.current.batteryState
    return state == .charging || state == .full
  }
  
  private func getPowerSource() -> String {
    let state = UIDevice.current.batteryState
    switch state {
    case .charging, .full:
      // iOS doesn't provide detailed power source info
      // We can only know if it's charging or not
      return "ac"  // Default to AC when charging
    case .unplugged:
      return "battery"
    case .unknown:
      return "unknown"
    @unknown default:
      return "unknown"
    }
  }
}
