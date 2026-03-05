/// A Flutter plugin for detecting whether your app is running on a real,
/// untampered device.
///
/// Provides comprehensive device security checks including root/jailbreak
/// detection, emulator detection, app tampering detection, network environment
/// analysis, biometric status, and hardware verification.
library;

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

  /// The shared instance of [RealDevice].
  static final RealDevice instance = RealDevice._();

  RealDevicePlatform get _platform => RealDevicePlatform.instance;

  /// Runs all security checks (or a configured subset) and returns a report.
  Future<DeviceSecurityReport> getSecurityReport({SecurityConfig? config}) =>
      _platform.getSecurityReport(config: config);

  // Device Integrity

  /// Whether the device is rooted (Android).
  Future<bool> get isRooted => _platform.isRooted;

  /// Whether the device is jailbroken (iOS).
  Future<bool> get isJailbroken => _platform.isJailbroken;

  /// Whether the app is running on an emulator (Android).
  Future<bool> get isEmulator => _platform.isEmulator;

  /// Whether the app is running on a simulator (iOS).
  Future<bool> get isSimulator => _platform.isSimulator;

  /// Whether developer options are enabled (Android).
  Future<bool> get isDeveloperOptionsEnabled =>
      _platform.isDeveloperOptionsEnabled;

  /// Whether ADB (Android Debug Bridge) is enabled.
  Future<bool> get isAdbEnabled => _platform.isAdbEnabled;

  /// Whether the bootloader is unlocked (Android).
  Future<bool> get isBootloaderUnlocked => _platform.isBootloaderUnlocked;

  /// Whether the device is running a custom ROM (Android).
  Future<bool> get isCustomRom => _platform.isCustomRom;

  /// Whether SELinux is in enforcing mode (Android).
  Future<bool> get isSeLinuxEnforcing => _platform.isSeLinuxEnforcing;

  /// Requests a Play Integrity token (Android).
  Future<String?> getPlayIntegrityToken() => _platform.getPlayIntegrityToken();

  /// Requests a DeviceCheck token (iOS).
  Future<String?> getDeviceCheckToken() => _platform.getDeviceCheckToken();

  /// Requests an App Attest key identifier (iOS).
  Future<String?> getAppAttestKeyId() => _platform.getAppAttestKeyId();

  // App Tampering

  /// Whether the app signature is valid.
  Future<bool> get isSignatureValid => _platform.isSignatureValid;

  /// Whether a hooking framework (e.g. Frida, Xposed) is detected.
  Future<bool> get isHookingFrameworkDetected =>
      _platform.isHookingFrameworkDetected;

  /// Whether a debugger is currently attached.
  Future<bool> get isDebuggerAttached => _platform.isDebuggerAttached;

  /// Whether the app has been cloned (dual/parallel apps).
  Future<bool> get isAppCloned => _platform.isAppCloned;

  /// Whether code injection has been detected.
  Future<bool> get isCodeInjectionDetected =>
      _platform.isCodeInjectionDetected;

  // Network & Environment

  /// Whether a VPN connection is active.
  Future<bool> get isVpnActive => _platform.isVpnActive;

  /// Whether an HTTP proxy is configured.
  Future<bool> get isProxyConfigured => _platform.isProxyConfigured;

  /// Whether mock location is enabled.
  Future<bool> get isMockLocationEnabled => _platform.isMockLocationEnabled;

  /// The offset in milliseconds between device time and actual time.
  Future<int> get timeManipulationOffsetMs =>
      _platform.timeManipulationOffsetMs;

  // Biometric & Identity

  /// Whether biometric hardware (fingerprint, face) is present.
  Future<bool> get isBiometricHardwarePresent =>
      _platform.isBiometricHardwarePresent;

  /// Whether biometrics are enrolled on the device.
  Future<bool> get isBiometricEnrolled => _platform.isBiometricEnrolled;

  /// Whether a device passcode (PIN, pattern, password) is set.
  Future<bool> get isDevicePasscodeSet => _platform.isDevicePasscodeSet;

  /// Whether a SIM card is present.
  Future<bool> get isSimPresent => _platform.isSimPresent;

  /// Whether the device has multiple user profiles.
  Future<bool> get hasMultipleUserProfiles =>
      _platform.hasMultipleUserProfiles;

  // Hardware

  /// Whether external input devices (keyboard, mouse) are connected.
  Future<bool> get hasExternalInputDevices =>
      _platform.hasExternalInputDevices;

  /// Whether NFC is enabled on the device.
  Future<bool> get isNfcEnabled => _platform.isNfcEnabled;

  /// Whether the camera hardware appears authentic.
  Future<bool> get isCameraAuthentic => _platform.isCameraAuthentic;
}
