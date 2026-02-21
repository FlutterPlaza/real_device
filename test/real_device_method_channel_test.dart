import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:real_device/src/constants.dart';
import 'package:real_device/src/real_device_method_channel.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final platform = MethodChannelRealDevice();
  const channel = MethodChannel(kMethodChannelName);

  final Map<String, dynamic> mockResponses = {
    kMethodIsRooted: true,
    kMethodIsJailbroken: false,
    kMethodIsEmulator: true,
    kMethodIsSimulator: false,
    kMethodIsDeveloperOptionsEnabled: false,
    kMethodIsAdbEnabled: true,
    kMethodIsBootloaderUnlocked: false,
    kMethodIsCustomRom: false,
    kMethodIsSeLinuxEnforcing: true,
    kMethodGetPlayIntegrityToken: 'token123',
    kMethodGetDeviceCheckToken: null,
    kMethodGetAppAttestKeyId: null,
    kMethodIsSignatureValid: true,
    kMethodIsHookingFrameworkDetected: false,
    kMethodIsDebuggerAttached: false,
    kMethodIsAppCloned: false,
    kMethodIsCodeInjectionDetected: false,
    kMethodIsVpnActive: true,
    kMethodIsProxyConfigured: false,
    kMethodIsMockLocationEnabled: false,
    kMethodTimeManipulationOffsetMs: 150,
    kMethodIsBiometricHardwarePresent: true,
    kMethodIsBiometricEnrolled: true,
    kMethodIsDevicePasscodeSet: true,
    kMethodIsSimPresent: true,
    kMethodHasMultipleUserProfiles: false,
    kMethodHasExternalInputDevices: false,
    kMethodIsNfcEnabled: true,
    kMethodIsCameraAuthentic: true,
    kMethodGetSecurityReport: <String, dynamic>{
      'isRooted': true,
      'isJailbroken': false,
      'isEmulator': false,
      'isSimulator': false,
      'isDeveloperOptionsEnabled': false,
      'isAdbEnabled': false,
      'isBootloaderUnlocked': false,
      'isCustomRom': false,
      'isSeLinuxEnforcing': true,
      'isSignatureValid': true,
      'isHookingFrameworkDetected': false,
      'isDebuggerAttached': false,
      'isAppCloned': false,
      'isCodeInjectionDetected': false,
      'isVpnActive': false,
      'isProxyConfigured': false,
      'isMockLocationEnabled': false,
      'timeManipulationOffsetMs': 0,
      'isBiometricHardwarePresent': true,
      'isBiometricEnrolled': true,
      'isDevicePasscodeSet': true,
      'isSimPresent': true,
      'hasMultipleUserProfiles': false,
      'hasExternalInputDevices': false,
      'isNfcEnabled': true,
      'isCameraAuthentic': true,
    },
  };

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
      return mockResponses[methodCall.method];
    });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  group('Device Integrity', () {
    test('isRooted returns true', () async {
      expect(await platform.isRooted, true);
    });

    test('isJailbroken returns false', () async {
      expect(await platform.isJailbroken, false);
    });

    test('isEmulator returns true', () async {
      expect(await platform.isEmulator, true);
    });

    test('isSimulator returns false', () async {
      expect(await platform.isSimulator, false);
    });

    test('isDeveloperOptionsEnabled returns false', () async {
      expect(await platform.isDeveloperOptionsEnabled, false);
    });

    test('isAdbEnabled returns true', () async {
      expect(await platform.isAdbEnabled, true);
    });

    test('isBootloaderUnlocked returns false', () async {
      expect(await platform.isBootloaderUnlocked, false);
    });

    test('isCustomRom returns false', () async {
      expect(await platform.isCustomRom, false);
    });

    test('isSeLinuxEnforcing returns true', () async {
      expect(await platform.isSeLinuxEnforcing, true);
    });

    test('getPlayIntegrityToken returns token', () async {
      expect(await platform.getPlayIntegrityToken(), 'token123');
    });
  });

  group('App Tampering', () {
    test('isSignatureValid returns true', () async {
      expect(await platform.isSignatureValid, true);
    });

    test('isHookingFrameworkDetected returns false', () async {
      expect(await platform.isHookingFrameworkDetected, false);
    });

    test('isDebuggerAttached returns false', () async {
      expect(await platform.isDebuggerAttached, false);
    });

    test('isAppCloned returns false', () async {
      expect(await platform.isAppCloned, false);
    });

    test('isCodeInjectionDetected returns false', () async {
      expect(await platform.isCodeInjectionDetected, false);
    });
  });

  group('Network & Environment', () {
    test('isVpnActive returns true', () async {
      expect(await platform.isVpnActive, true);
    });

    test('isProxyConfigured returns false', () async {
      expect(await platform.isProxyConfigured, false);
    });

    test('isMockLocationEnabled returns false', () async {
      expect(await platform.isMockLocationEnabled, false);
    });

    test('timeManipulationOffsetMs returns 150', () async {
      expect(await platform.timeManipulationOffsetMs, 150);
    });
  });

  group('Biometric & Identity', () {
    test('isBiometricHardwarePresent returns true', () async {
      expect(await platform.isBiometricHardwarePresent, true);
    });

    test('isBiometricEnrolled returns true', () async {
      expect(await platform.isBiometricEnrolled, true);
    });

    test('isDevicePasscodeSet returns true', () async {
      expect(await platform.isDevicePasscodeSet, true);
    });

    test('isSimPresent returns true', () async {
      expect(await platform.isSimPresent, true);
    });

    test('hasMultipleUserProfiles returns false', () async {
      expect(await platform.hasMultipleUserProfiles, false);
    });
  });

  group('Hardware', () {
    test('hasExternalInputDevices returns false', () async {
      expect(await platform.hasExternalInputDevices, false);
    });

    test('isNfcEnabled returns true', () async {
      expect(await platform.isNfcEnabled, true);
    });

    test('isCameraAuthentic returns true', () async {
      expect(await platform.isCameraAuthentic, true);
    });
  });

  group('Batch report', () {
    test('getSecurityReport returns DeviceSecurityReport', () async {
      final report = await platform.getSecurityReport();
      expect(report.deviceIntegrity.isRooted, true);
      expect(report.appTampering.isSignatureValid, true);
      expect(report.networkEnvironment.isVpnActive, false);
      expect(report.biometricIdentity.isBiometricHardwarePresent, true);
      expect(report.hardware.isCameraAuthentic, true);
    });
  });
}
