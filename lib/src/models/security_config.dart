/// Configuration for controlling which security checks to run.
class SecurityConfig {
  /// Set of individual check method names to skip.
  final Set<String> skipChecks;

  /// Whether to skip all device integrity checks.
  final bool skipDeviceIntegrity;

  /// Whether to skip all app tampering checks.
  final bool skipAppTampering;

  /// Whether to skip all network environment checks.
  final bool skipNetworkEnvironment;

  /// Whether to skip all biometric identity checks.
  final bool skipBiometricIdentity;

  /// Whether to skip all hardware checks.
  final bool skipHardware;

  /// Creates a [SecurityConfig] to control which checks to run.
  const SecurityConfig({
    this.skipChecks = const {},
    this.skipDeviceIntegrity = false,
    this.skipAppTampering = false,
    this.skipNetworkEnvironment = false,
    this.skipBiometricIdentity = false,
    this.skipHardware = false,
  });

  /// Converts this config to a [Map] for platform channel serialization.
  Map<String, dynamic> toMap() {
    return {
      'skipChecks': skipChecks.toList(),
      'skipDeviceIntegrity': skipDeviceIntegrity,
      'skipAppTampering': skipAppTampering,
      'skipNetworkEnvironment': skipNetworkEnvironment,
      'skipBiometricIdentity': skipBiometricIdentity,
      'skipHardware': skipHardware,
    };
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SecurityConfig &&
          runtimeType == other.runtimeType &&
          skipDeviceIntegrity == other.skipDeviceIntegrity &&
          skipAppTampering == other.skipAppTampering &&
          skipNetworkEnvironment == other.skipNetworkEnvironment &&
          skipBiometricIdentity == other.skipBiometricIdentity &&
          skipHardware == other.skipHardware &&
          _setEquals(skipChecks, other.skipChecks);

  @override
  int get hashCode => Object.hash(
        skipChecks.length,
        skipDeviceIntegrity,
        skipAppTampering,
        skipNetworkEnvironment,
        skipBiometricIdentity,
        skipHardware,
      );

  static bool _setEquals<T>(Set<T> a, Set<T> b) {
    if (a.length != b.length) return false;
    return a.containsAll(b);
  }
}
