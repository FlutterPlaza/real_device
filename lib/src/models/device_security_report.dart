import 'device_integrity_status.dart';
import 'app_tampering_status.dart';
import 'network_environment_status.dart';
import 'biometric_identity_status.dart';
import 'hardware_status.dart';

/// Aggregated security report containing all device check results.
class DeviceSecurityReport {
  final DeviceIntegrityStatus deviceIntegrity;
  final AppTamperingStatus appTampering;
  final NetworkEnvironmentStatus networkEnvironment;
  final BiometricIdentityStatus biometricIdentity;
  final HardwareStatus hardware;

  const DeviceSecurityReport({
    required this.deviceIntegrity,
    required this.appTampering,
    required this.networkEnvironment,
    required this.biometricIdentity,
    required this.hardware,
  });

  /// Returns `true` if all groups report a secure state.
  bool get isSecure =>
      deviceIntegrity.isSecure &&
      appTampering.isSecure &&
      networkEnvironment.isSecure &&
      biometricIdentity.isSecure &&
      hardware.isSecure;

  factory DeviceSecurityReport.fromMap(Map<String, dynamic> map) {
    return DeviceSecurityReport(
      deviceIntegrity: DeviceIntegrityStatus.fromMap(map),
      appTampering: AppTamperingStatus.fromMap(map),
      networkEnvironment: NetworkEnvironmentStatus.fromMap(map),
      biometricIdentity: BiometricIdentityStatus.fromMap(map),
      hardware: HardwareStatus.fromMap(map),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      ...deviceIntegrity.toMap(),
      ...appTampering.toMap(),
      ...networkEnvironment.toMap(),
      ...biometricIdentity.toMap(),
      ...hardware.toMap(),
    };
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DeviceSecurityReport &&
          runtimeType == other.runtimeType &&
          deviceIntegrity == other.deviceIntegrity &&
          appTampering == other.appTampering &&
          networkEnvironment == other.networkEnvironment &&
          biometricIdentity == other.biometricIdentity &&
          hardware == other.hardware;

  @override
  int get hashCode => Object.hash(
        deviceIntegrity,
        appTampering,
        networkEnvironment,
        biometricIdentity,
        hardware,
      );
}
