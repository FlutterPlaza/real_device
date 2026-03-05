import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'models/device_security_report.dart';
import 'models/security_config.dart';
import 'real_device_method_channel.dart';

/// Platform interface for the real_device plugin.
///
/// Platform-specific implementations should extend this class rather than
/// implement it, to ensure forward compatibility.
abstract class RealDevicePlatform extends PlatformInterface {
  /// Constructs a [RealDevicePlatform].
  RealDevicePlatform() : super(token: _token);

  static final Object _token = Object();

  static RealDevicePlatform _instance = MethodChannelRealDevice();

  /// The current platform-specific implementation.
  static RealDevicePlatform get instance => _instance;

  /// Sets the platform-specific implementation to use.
  static set instance(RealDevicePlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  /// Runs all security checks (or a configured subset) and returns a report.
  Future<DeviceSecurityReport> getSecurityReport({SecurityConfig? config}) {
    throw UnimplementedError(
        'getSecurityReport() has not been implemented.');
  }

  // Device Integrity

  /// Whether the device is rooted (Android).
  Future<bool> get isRooted =>
      throw UnimplementedError('isRooted has not been implemented.');

  /// Whether the device is jailbroken (iOS).
  Future<bool> get isJailbroken =>
      throw UnimplementedError('isJailbroken has not been implemented.');

  /// Whether the app is running on an emulator (Android).
  Future<bool> get isEmulator =>
      throw UnimplementedError('isEmulator has not been implemented.');

  /// Whether the app is running on a simulator (iOS).
  Future<bool> get isSimulator =>
      throw UnimplementedError('isSimulator has not been implemented.');

  /// Whether developer options are enabled (Android).
  Future<bool> get isDeveloperOptionsEnabled => throw UnimplementedError(
      'isDeveloperOptionsEnabled has not been implemented.');

  /// Whether ADB (Android Debug Bridge) is enabled.
  Future<bool> get isAdbEnabled =>
      throw UnimplementedError('isAdbEnabled has not been implemented.');

  /// Whether the bootloader is unlocked (Android).
  Future<bool> get isBootloaderUnlocked => throw UnimplementedError(
      'isBootloaderUnlocked has not been implemented.');

  /// Whether the device is running a custom ROM (Android).
  Future<bool> get isCustomRom =>
      throw UnimplementedError('isCustomRom has not been implemented.');

  /// Whether SELinux is in enforcing mode (Android).
  Future<bool> get isSeLinuxEnforcing =>
      throw UnimplementedError('isSeLinuxEnforcing has not been implemented.');

  /// Requests a Play Integrity token (Android).
  Future<String?> getPlayIntegrityToken() =>
      throw UnimplementedError(
          'getPlayIntegrityToken() has not been implemented.');

  /// Requests a DeviceCheck token (iOS).
  Future<String?> getDeviceCheckToken() =>
      throw UnimplementedError(
          'getDeviceCheckToken() has not been implemented.');

  /// Requests an App Attest key identifier (iOS).
  Future<String?> getAppAttestKeyId() =>
      throw UnimplementedError(
          'getAppAttestKeyId() has not been implemented.');

  // App Tampering

  /// Whether the app signature is valid.
  Future<bool> get isSignatureValid =>
      throw UnimplementedError('isSignatureValid has not been implemented.');

  /// Whether a hooking framework (e.g. Frida, Xposed) is detected.
  Future<bool> get isHookingFrameworkDetected => throw UnimplementedError(
      'isHookingFrameworkDetected has not been implemented.');

  /// Whether a debugger is currently attached.
  Future<bool> get isDebuggerAttached =>
      throw UnimplementedError('isDebuggerAttached has not been implemented.');

  /// Whether the app has been cloned (dual/parallel apps).
  Future<bool> get isAppCloned =>
      throw UnimplementedError('isAppCloned has not been implemented.');

  /// Whether code injection has been detected.
  Future<bool> get isCodeInjectionDetected => throw UnimplementedError(
      'isCodeInjectionDetected has not been implemented.');

  // Network & Environment

  /// Whether a VPN connection is active.
  Future<bool> get isVpnActive =>
      throw UnimplementedError('isVpnActive has not been implemented.');

  /// Whether an HTTP proxy is configured.
  Future<bool> get isProxyConfigured =>
      throw UnimplementedError('isProxyConfigured has not been implemented.');

  /// Whether mock location is enabled.
  Future<bool> get isMockLocationEnabled => throw UnimplementedError(
      'isMockLocationEnabled has not been implemented.');

  /// The offset in milliseconds between device time and actual time.
  Future<int> get timeManipulationOffsetMs => throw UnimplementedError(
      'timeManipulationOffsetMs has not been implemented.');

  // Biometric & Identity

  /// Whether biometric hardware (fingerprint, face) is present.
  Future<bool> get isBiometricHardwarePresent => throw UnimplementedError(
      'isBiometricHardwarePresent has not been implemented.');

  /// Whether biometrics are enrolled on the device.
  Future<bool> get isBiometricEnrolled =>
      throw UnimplementedError('isBiometricEnrolled has not been implemented.');

  /// Whether a device passcode (PIN, pattern, password) is set.
  Future<bool> get isDevicePasscodeSet =>
      throw UnimplementedError('isDevicePasscodeSet has not been implemented.');

  /// Whether a SIM card is present.
  Future<bool> get isSimPresent =>
      throw UnimplementedError('isSimPresent has not been implemented.');

  /// Whether the device has multiple user profiles.
  Future<bool> get hasMultipleUserProfiles => throw UnimplementedError(
      'hasMultipleUserProfiles has not been implemented.');

  // Hardware

  /// Whether external input devices (keyboard, mouse) are connected.
  Future<bool> get hasExternalInputDevices => throw UnimplementedError(
      'hasExternalInputDevices has not been implemented.');

  /// Whether NFC is enabled on the device.
  Future<bool> get isNfcEnabled =>
      throw UnimplementedError('isNfcEnabled has not been implemented.');

  /// Whether the camera hardware appears authentic.
  Future<bool> get isCameraAuthentic =>
      throw UnimplementedError('isCameraAuthentic has not been implemented.');
}
