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
        deviceIntegrity: DeviceIntegrityStatus(isRooted: false),
        appTampering: AppTamperingStatus(isSignatureValid: true),
        networkEnvironment: NetworkEnvironmentStatus(isVpnActive: false),
        biometricIdentity:
            BiometricIdentityStatus(isBiometricHardwarePresent: true),
        hardware: HardwareStatus(isCameraAuthentic: true),
      ));

  @override
  Future<bool> get isRooted => Future.value(false);
  @override
  Future<bool> get isJailbroken => Future.value(false);
  @override
  Future<bool> get isEmulator => Future.value(false);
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

  group('RealDevice singleton', () {
    late MockRealDevicePlatform mockPlatform;

    setUp(() {
      mockPlatform = MockRealDevicePlatform();
      RealDevicePlatform.instance = mockPlatform;
    });

    tearDown(() {
      RealDevicePlatform.instance = initialPlatform;
    });

    test('instance is singleton', () {
      expect(identical(RealDevice.instance, RealDevice.instance), true);
    });

    test('isRooted delegates to platform', () async {
      expect(await RealDevice.instance.isRooted, false);
    });

    test('isEmulator delegates to platform', () async {
      expect(await RealDevice.instance.isEmulator, false);
    });

    test('isVpnActive delegates to platform', () async {
      expect(await RealDevice.instance.isVpnActive, false);
    });

    test('getSecurityReport returns report', () async {
      final report = await RealDevice.instance.getSecurityReport();
      expect(report.isSecure, true);
      expect(report.deviceIntegrity.isRooted, false);
    });

    test('getSecurityReport with config', () async {
      final config = SecurityConfig(skipChecks: {'isRooted'});
      final report =
          await RealDevice.instance.getSecurityReport(config: config);
      expect(report, isNotNull);
    });
  });

  group('Model tests', () {
    test('DeviceIntegrityStatus isSecure', () {
      const safe = DeviceIntegrityStatus(
          isRooted: false, isEmulator: false, isSeLinuxEnforcing: true);
      expect(safe.isSecure, true);

      const rooted = DeviceIntegrityStatus(isRooted: true);
      expect(rooted.isSecure, false);

      const selinuxOff = DeviceIntegrityStatus(isSeLinuxEnforcing: false);
      expect(selinuxOff.isSecure, false);
    });

    test('AppTamperingStatus isSecure', () {
      const safe = AppTamperingStatus(
          isSignatureValid: true, isHookingFrameworkDetected: false);
      expect(safe.isSecure, true);

      const tampered = AppTamperingStatus(isSignatureValid: false);
      expect(tampered.isSecure, false);

      const hooked = AppTamperingStatus(isHookingFrameworkDetected: true);
      expect(hooked.isSecure, false);
    });

    test('NetworkEnvironmentStatus isSecure', () {
      const safe = NetworkEnvironmentStatus(
          isVpnActive: false, timeManipulationOffsetMs: 100);
      expect(safe.isSecure, true);

      const vpn = NetworkEnvironmentStatus(isVpnActive: true);
      expect(vpn.isSecure, false);

      const timeTamper =
          NetworkEnvironmentStatus(timeManipulationOffsetMs: 60000);
      expect(timeTamper.isSecure, false);
    });

    test('BiometricIdentityStatus isSecure', () {
      const safe = BiometricIdentityStatus(hasMultipleUserProfiles: false);
      expect(safe.isSecure, true);

      const multi = BiometricIdentityStatus(hasMultipleUserProfiles: true);
      expect(multi.isSecure, false);
    });

    test('HardwareStatus isSecure', () {
      const safe = HardwareStatus(isCameraAuthentic: true);
      expect(safe.isSecure, true);

      const fake = HardwareStatus(isCameraAuthentic: false);
      expect(fake.isSecure, false);
    });

    test('DeviceSecurityReport isSecure aggregates all groups', () {
      const secure = DeviceSecurityReport(
        deviceIntegrity: DeviceIntegrityStatus(isRooted: false),
        appTampering: AppTamperingStatus(isSignatureValid: true),
        networkEnvironment: NetworkEnvironmentStatus(isVpnActive: false),
        biometricIdentity:
            BiometricIdentityStatus(hasMultipleUserProfiles: false),
        hardware: HardwareStatus(isCameraAuthentic: true),
      );
      expect(secure.isSecure, true);

      const insecure = DeviceSecurityReport(
        deviceIntegrity: DeviceIntegrityStatus(isRooted: true),
        appTampering: AppTamperingStatus(isSignatureValid: true),
        networkEnvironment: NetworkEnvironmentStatus(isVpnActive: false),
        biometricIdentity:
            BiometricIdentityStatus(hasMultipleUserProfiles: false),
        hardware: HardwareStatus(isCameraAuthentic: true),
      );
      expect(insecure.isSecure, false);
    });

    test('DeviceSecurityReport fromMap/toMap roundtrip', () {
      final map = <String, dynamic>{
        'isRooted': true,
        'isJailbroken': null,
        'isEmulator': false,
        'isSimulator': null,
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
        'timeManipulationOffsetMs': 42,
        'isBiometricHardwarePresent': true,
        'isBiometricEnrolled': true,
        'isDevicePasscodeSet': true,
        'isSimPresent': true,
        'hasMultipleUserProfiles': false,
        'hasExternalInputDevices': false,
        'isNfcEnabled': true,
        'isCameraAuthentic': true,
      };

      final report = DeviceSecurityReport.fromMap(map);
      expect(report.deviceIntegrity.isRooted, true);
      expect(report.networkEnvironment.timeManipulationOffsetMs, 42);
      expect(report.toMap(), map);
    });

    test('SecurityConfig toMap', () {
      const config = SecurityConfig(
        skipChecks: {'isRooted', 'isVpnActive'},
        skipDeviceIntegrity: true,
      );
      final map = config.toMap();
      expect(map['skipDeviceIntegrity'], true);
      expect((map['skipChecks'] as List).length, 2);
    });

    test('Model equality', () {
      const a = DeviceIntegrityStatus(isRooted: true, isEmulator: false);
      const b = DeviceIntegrityStatus(isRooted: true, isEmulator: false);
      expect(a, equals(b));
      expect(a.hashCode, b.hashCode);

      const c = DeviceIntegrityStatus(isRooted: false);
      expect(a, isNot(equals(c)));
    });
  });
}
