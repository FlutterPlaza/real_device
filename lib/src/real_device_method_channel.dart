import 'package:flutter/services.dart';

import 'constants.dart';
import 'models/device_security_report.dart';
import 'models/security_config.dart';
import 'real_device_platform_interface.dart';

/// Method channel implementation of [RealDevicePlatform].
class MethodChannelRealDevice extends RealDevicePlatform {
  /// The method channel used to communicate with native platforms.
  final MethodChannel _channel = const MethodChannel(kMethodChannelName);

  @override
  Future<DeviceSecurityReport> getSecurityReport({SecurityConfig? config}) async {
    final result = await _channel.invokeMapMethod<String, dynamic>(
      kMethodGetSecurityReport,
      config?.toMap(),
    );
    return DeviceSecurityReport.fromMap(result ?? {});
  }

  // Device Integrity

  @override
  Future<bool> get isRooted async =>
      await _channel.invokeMethod<bool>(kMethodIsRooted) ?? false;

  @override
  Future<bool> get isJailbroken async =>
      await _channel.invokeMethod<bool>(kMethodIsJailbroken) ?? false;

  @override
  Future<bool> get isEmulator async =>
      await _channel.invokeMethod<bool>(kMethodIsEmulator) ?? false;

  @override
  Future<bool> get isSimulator async =>
      await _channel.invokeMethod<bool>(kMethodIsSimulator) ?? false;

  @override
  Future<bool> get isDeveloperOptionsEnabled async =>
      await _channel.invokeMethod<bool>(kMethodIsDeveloperOptionsEnabled) ??
      false;

  @override
  Future<bool> get isAdbEnabled async =>
      await _channel.invokeMethod<bool>(kMethodIsAdbEnabled) ?? false;

  @override
  Future<bool> get isBootloaderUnlocked async =>
      await _channel.invokeMethod<bool>(kMethodIsBootloaderUnlocked) ?? false;

  @override
  Future<bool> get isCustomRom async =>
      await _channel.invokeMethod<bool>(kMethodIsCustomRom) ?? false;

  @override
  Future<bool> get isSeLinuxEnforcing async =>
      await _channel.invokeMethod<bool>(kMethodIsSeLinuxEnforcing) ?? true;

  @override
  Future<String?> getPlayIntegrityToken() =>
      _channel.invokeMethod<String>(kMethodGetPlayIntegrityToken);

  @override
  Future<String?> getDeviceCheckToken() =>
      _channel.invokeMethod<String>(kMethodGetDeviceCheckToken);

  @override
  Future<String?> getAppAttestKeyId() =>
      _channel.invokeMethod<String>(kMethodGetAppAttestKeyId);

  // App Tampering

  @override
  Future<bool> get isSignatureValid async =>
      await _channel.invokeMethod<bool>(kMethodIsSignatureValid) ?? true;

  @override
  Future<bool> get isHookingFrameworkDetected async =>
      await _channel.invokeMethod<bool>(kMethodIsHookingFrameworkDetected) ??
      false;

  @override
  Future<bool> get isDebuggerAttached async =>
      await _channel.invokeMethod<bool>(kMethodIsDebuggerAttached) ?? false;

  @override
  Future<bool> get isAppCloned async =>
      await _channel.invokeMethod<bool>(kMethodIsAppCloned) ?? false;

  @override
  Future<bool> get isCodeInjectionDetected async =>
      await _channel.invokeMethod<bool>(kMethodIsCodeInjectionDetected) ??
      false;

  // Network & Environment

  @override
  Future<bool> get isVpnActive async =>
      await _channel.invokeMethod<bool>(kMethodIsVpnActive) ?? false;

  @override
  Future<bool> get isProxyConfigured async =>
      await _channel.invokeMethod<bool>(kMethodIsProxyConfigured) ?? false;

  @override
  Future<bool> get isMockLocationEnabled async =>
      await _channel.invokeMethod<bool>(kMethodIsMockLocationEnabled) ?? false;

  @override
  Future<int> get timeManipulationOffsetMs async =>
      await _channel.invokeMethod<int>(kMethodTimeManipulationOffsetMs) ?? 0;

  // Biometric & Identity

  @override
  Future<bool> get isBiometricHardwarePresent async =>
      await _channel.invokeMethod<bool>(kMethodIsBiometricHardwarePresent) ??
      false;

  @override
  Future<bool> get isBiometricEnrolled async =>
      await _channel.invokeMethod<bool>(kMethodIsBiometricEnrolled) ?? false;

  @override
  Future<bool> get isDevicePasscodeSet async =>
      await _channel.invokeMethod<bool>(kMethodIsDevicePasscodeSet) ?? false;

  @override
  Future<bool> get isSimPresent async =>
      await _channel.invokeMethod<bool>(kMethodIsSimPresent) ?? false;

  @override
  Future<bool> get hasMultipleUserProfiles async =>
      await _channel.invokeMethod<bool>(kMethodHasMultipleUserProfiles) ??
      false;

  // Hardware

  @override
  Future<bool> get hasExternalInputDevices async =>
      await _channel.invokeMethod<bool>(kMethodHasExternalInputDevices) ??
      false;

  @override
  Future<bool> get isNfcEnabled async =>
      await _channel.invokeMethod<bool>(kMethodIsNfcEnabled) ?? false;

  @override
  Future<bool> get isCameraAuthentic async =>
      await _channel.invokeMethod<bool>(kMethodIsCameraAuthentic) ?? true;
}
