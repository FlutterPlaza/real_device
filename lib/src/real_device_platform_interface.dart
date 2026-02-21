import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'models/device_security_report.dart';
import 'models/security_config.dart';
import 'real_device_method_channel.dart';

abstract class RealDevicePlatform extends PlatformInterface {
  RealDevicePlatform() : super(token: _token);

  static final Object _token = Object();

  static RealDevicePlatform _instance = MethodChannelRealDevice();

  static RealDevicePlatform get instance => _instance;

  static set instance(RealDevicePlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  // Batch
  Future<DeviceSecurityReport> getSecurityReport({SecurityConfig? config}) {
    throw UnimplementedError(
        'getSecurityReport() has not been implemented.');
  }

  // Device Integrity
  Future<bool> get isRooted =>
      throw UnimplementedError('isRooted has not been implemented.');

  Future<bool> get isJailbroken =>
      throw UnimplementedError('isJailbroken has not been implemented.');

  Future<bool> get isEmulator =>
      throw UnimplementedError('isEmulator has not been implemented.');

  Future<bool> get isSimulator =>
      throw UnimplementedError('isSimulator has not been implemented.');

  Future<bool> get isDeveloperOptionsEnabled => throw UnimplementedError(
      'isDeveloperOptionsEnabled has not been implemented.');

  Future<bool> get isAdbEnabled =>
      throw UnimplementedError('isAdbEnabled has not been implemented.');

  Future<bool> get isBootloaderUnlocked => throw UnimplementedError(
      'isBootloaderUnlocked has not been implemented.');

  Future<bool> get isCustomRom =>
      throw UnimplementedError('isCustomRom has not been implemented.');

  Future<bool> get isSeLinuxEnforcing =>
      throw UnimplementedError('isSeLinuxEnforcing has not been implemented.');

  Future<String?> getPlayIntegrityToken() =>
      throw UnimplementedError(
          'getPlayIntegrityToken() has not been implemented.');

  Future<String?> getDeviceCheckToken() =>
      throw UnimplementedError(
          'getDeviceCheckToken() has not been implemented.');

  Future<String?> getAppAttestKeyId() =>
      throw UnimplementedError(
          'getAppAttestKeyId() has not been implemented.');

  // App Tampering
  Future<bool> get isSignatureValid =>
      throw UnimplementedError('isSignatureValid has not been implemented.');

  Future<bool> get isHookingFrameworkDetected => throw UnimplementedError(
      'isHookingFrameworkDetected has not been implemented.');

  Future<bool> get isDebuggerAttached =>
      throw UnimplementedError('isDebuggerAttached has not been implemented.');

  Future<bool> get isAppCloned =>
      throw UnimplementedError('isAppCloned has not been implemented.');

  Future<bool> get isCodeInjectionDetected => throw UnimplementedError(
      'isCodeInjectionDetected has not been implemented.');

  // Network & Environment
  Future<bool> get isVpnActive =>
      throw UnimplementedError('isVpnActive has not been implemented.');

  Future<bool> get isProxyConfigured =>
      throw UnimplementedError('isProxyConfigured has not been implemented.');

  Future<bool> get isMockLocationEnabled => throw UnimplementedError(
      'isMockLocationEnabled has not been implemented.');

  Future<int> get timeManipulationOffsetMs => throw UnimplementedError(
      'timeManipulationOffsetMs has not been implemented.');

  // Biometric & Identity
  Future<bool> get isBiometricHardwarePresent => throw UnimplementedError(
      'isBiometricHardwarePresent has not been implemented.');

  Future<bool> get isBiometricEnrolled =>
      throw UnimplementedError('isBiometricEnrolled has not been implemented.');

  Future<bool> get isDevicePasscodeSet =>
      throw UnimplementedError('isDevicePasscodeSet has not been implemented.');

  Future<bool> get isSimPresent =>
      throw UnimplementedError('isSimPresent has not been implemented.');

  Future<bool> get hasMultipleUserProfiles => throw UnimplementedError(
      'hasMultipleUserProfiles has not been implemented.');

  // Hardware
  Future<bool> get hasExternalInputDevices => throw UnimplementedError(
      'hasExternalInputDevices has not been implemented.');

  Future<bool> get isNfcEnabled =>
      throw UnimplementedError('isNfcEnabled has not been implemented.');

  Future<bool> get isCameraAuthentic =>
      throw UnimplementedError('isCameraAuthentic has not been implemented.');
}
