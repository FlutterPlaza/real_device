import 'package:flutter_test/flutter_test.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:real_device/real_device.dart';
import 'package:real_device/src/real_device_method_channel.dart';

class MockRealDevicePlatform
    with MockPlatformInterfaceMixin
    implements RealDevicePlatform {
  @override
  Future<DeviceSecurityReport> getSecurityReport({SecurityConfig? config}) =>
      Future.value(const DeviceSecurityReport(
        deviceIntegrity: DeviceIntegrityStatus(),
        appTampering: AppTamperingStatus(),
        networkEnvironment: NetworkEnvironmentStatus(),
        biometricIdentity: BiometricIdentityStatus(),
        hardware: HardwareStatus(),
      ));

  @override
  Future<bool> get isRooted => Future.value(true);
  @override
  Future<bool> get isJailbroken => Future.value(false);
  @override
  Future<bool> get isEmulator => Future.value(true);
  @override
  Future<bool> get isSimulator => Future.value(false);
  @override
  Future<bool> get isDeveloperOptionsEnabled => Future.value(false);
  @override
  Future<bool> get isAdbEnabled => Future.value(false);
  @override
  Future<bool> get isBootloaderUnlocked => Future.value(false);
  @override
  Future<bool> get isCustomRom => Future.value(false);
  @override
  Future<bool> get isSeLinuxEnforcing => Future.value(true);
  @override
  Future<String?> getPlayIntegrityToken() => Future.value(null);
  @override
  Future<String?> getDeviceCheckToken() => Future.value(null);
  @override
  Future<String?> getAppAttestKeyId() => Future.value(null);

  @override
  Future<bool> get isSignatureValid => Future.value(true);
  @override
  Future<bool> get isHookingFrameworkDetected => Future.value(false);
  @override
  Future<bool> get isDebuggerAttached => Future.value(false);
  @override
  Future<bool> get isAppCloned => Future.value(false);
  @override
  Future<bool> get isCodeInjectionDetected => Future.value(false);

  @override
  Future<bool> get isVpnActive => Future.value(false);
  @override
  Future<bool> get isProxyConfigured => Future.value(false);
  @override
  Future<bool> get isMockLocationEnabled => Future.value(false);
  @override
  Future<int> get timeManipulationOffsetMs => Future.value(0);

  @override
  Future<bool> get isBiometricHardwarePresent => Future.value(true);
  @override
  Future<bool> get isBiometricEnrolled => Future.value(true);
  @override
  Future<bool> get isDevicePasscodeSet => Future.value(true);
  @override
  Future<bool> get isSimPresent => Future.value(true);
  @override
  Future<bool> get hasMultipleUserProfiles => Future.value(false);

  @override
  Future<bool> get hasExternalInputDevices => Future.value(false);
  @override
  Future<bool> get isNfcEnabled => Future.value(true);
  @override
  Future<bool> get isCameraAuthentic => Future.value(true);
}

void main() {
  final RealDevicePlatform initialPlatform = RealDevicePlatform.instance;

  test('$MethodChannelRealDevice is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelRealDevice>());
  });

  test('Mock platform can be set and used', () async {
    final mock = MockRealDevicePlatform();
    RealDevicePlatform.instance = mock;

    expect(await RealDevicePlatform.instance.isRooted, true);
    expect(await RealDevicePlatform.instance.isEmulator, true);
    expect(await RealDevicePlatform.instance.isVpnActive, false);

    // Restore
    RealDevicePlatform.instance = initialPlatform;
  });
}
