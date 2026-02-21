export 'src/models/device_security_report.dart';
export 'src/models/device_integrity_status.dart';
export 'src/models/app_tampering_status.dart';
export 'src/models/network_environment_status.dart';
export 'src/models/biometric_identity_status.dart';
export 'src/models/hardware_status.dart';
export 'src/models/security_config.dart';
export 'src/real_device_platform_interface.dart';

import 'src/models/device_security_report.dart';
import 'src/models/security_config.dart';
import 'src/real_device_platform_interface.dart';

/// Singleton entry point for all device security checks.
class RealDevice {
  RealDevice._();

  static final RealDevice instance = RealDevice._();

  RealDevicePlatform get _platform => RealDevicePlatform.instance;

  /// Runs all security checks (or a configured subset) and returns a report.
  Future<DeviceSecurityReport> getSecurityReport({SecurityConfig? config}) =>
      _platform.getSecurityReport(config: config);

  // Device Integrity

  Future<bool> get isRooted => _platform.isRooted;
  Future<bool> get isJailbroken => _platform.isJailbroken;
  Future<bool> get isEmulator => _platform.isEmulator;
  Future<bool> get isSimulator => _platform.isSimulator;
  Future<bool> get isDeveloperOptionsEnabled =>
      _platform.isDeveloperOptionsEnabled;
  Future<bool> get isAdbEnabled => _platform.isAdbEnabled;
  Future<bool> get isBootloaderUnlocked => _platform.isBootloaderUnlocked;
  Future<bool> get isCustomRom => _platform.isCustomRom;
  Future<bool> get isSeLinuxEnforcing => _platform.isSeLinuxEnforcing;
  Future<String?> getPlayIntegrityToken() => _platform.getPlayIntegrityToken();
  Future<String?> getDeviceCheckToken() => _platform.getDeviceCheckToken();
  Future<String?> getAppAttestKeyId() => _platform.getAppAttestKeyId();

  // App Tampering

  Future<bool> get isSignatureValid => _platform.isSignatureValid;
  Future<bool> get isHookingFrameworkDetected =>
      _platform.isHookingFrameworkDetected;
  Future<bool> get isDebuggerAttached => _platform.isDebuggerAttached;
  Future<bool> get isAppCloned => _platform.isAppCloned;
  Future<bool> get isCodeInjectionDetected =>
      _platform.isCodeInjectionDetected;

  // Network & Environment

  Future<bool> get isVpnActive => _platform.isVpnActive;
  Future<bool> get isProxyConfigured => _platform.isProxyConfigured;
  Future<bool> get isMockLocationEnabled => _platform.isMockLocationEnabled;
  Future<int> get timeManipulationOffsetMs =>
      _platform.timeManipulationOffsetMs;

  // Biometric & Identity

  Future<bool> get isBiometricHardwarePresent =>
      _platform.isBiometricHardwarePresent;
  Future<bool> get isBiometricEnrolled => _platform.isBiometricEnrolled;
  Future<bool> get isDevicePasscodeSet => _platform.isDevicePasscodeSet;
  Future<bool> get isSimPresent => _platform.isSimPresent;
  Future<bool> get hasMultipleUserProfiles =>
      _platform.hasMultipleUserProfiles;

  // Hardware

  Future<bool> get hasExternalInputDevices =>
      _platform.hasExternalInputDevices;
  Future<bool> get isNfcEnabled => _platform.isNfcEnabled;
  Future<bool> get isCameraAuthentic => _platform.isCameraAuthentic;
}
