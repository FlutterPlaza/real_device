import 'device_integrity_status.dart';
import 'app_tampering_status.dart';
import 'network_environment_status.dart';
import 'biometric_identity_status.dart';
import 'hardware_status.dart';

/// Aggregated security report containing all device check results.
class DeviceSecurityReport {
  /// Results of device integrity checks (root, jailbreak, emulator, etc.).
  final DeviceIntegrityStatus deviceIntegrity;

  /// Results of app tampering checks (signature, hooking, debugger, etc.).
  final AppTamperingStatus appTampering;

  /// Results of network environment checks (VPN, proxy, mock location, etc.).
  final NetworkEnvironmentStatus networkEnvironment;

  /// Results of biometric and identity checks.
  final BiometricIdentityStatus biometricIdentity;

  /// Results of hardware checks (external devices, NFC, camera, etc.).
  final HardwareStatus hardware;

  /// Creates a [DeviceSecurityReport] with the given group results.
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

  /// Creates a [DeviceSecurityReport] from a platform channel [map].
  factory DeviceSecurityReport.fromMap(Map<String, dynamic> map) {
    return DeviceSecurityReport(
      deviceIntegrity: DeviceIntegrityStatus.fromMap(map),
      appTampering: AppTamperingStatus.fromMap(map),
      networkEnvironment: NetworkEnvironmentStatus.fromMap(map),
      biometricIdentity: BiometricIdentityStatus.fromMap(map),
      hardware: HardwareStatus.fromMap(map),
    );
  }

  /// Converts this report to a flat [Map] for platform channel serialization.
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
