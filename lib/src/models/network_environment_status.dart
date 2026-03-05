/// Status of network environment checks.
class NetworkEnvironmentStatus {
  /// Whether a VPN connection is active.
  final bool? isVpnActive;

  /// Whether an HTTP proxy is configured.
  final bool? isProxyConfigured;

  /// Whether mock location is enabled.
  final bool? isMockLocationEnabled;

  /// The offset in milliseconds between device time and actual time.
  final int? timeManipulationOffsetMs;

  /// Creates a [NetworkEnvironmentStatus] with the given check results.
  const NetworkEnvironmentStatus({
    this.isVpnActive,
    this.isProxyConfigured,
    this.isMockLocationEnabled,
    this.timeManipulationOffsetMs,
  });

  /// Returns `true` if no network environment issues were detected.
  /// Fields that are `null` (skipped/not applicable) are ignored.
  bool get isSecure {
    if (isVpnActive == true) return false;
    if (isProxyConfigured == true) return false;
    if (isMockLocationEnabled == true) return false;
    if (timeManipulationOffsetMs != null &&
        timeManipulationOffsetMs!.abs() > 30000) {
      return false;
    }
    return true;
  }

  /// Creates a [NetworkEnvironmentStatus] from a platform channel [map].
  factory NetworkEnvironmentStatus.fromMap(Map<String, dynamic> map) {
    return NetworkEnvironmentStatus(
      isVpnActive: map['isVpnActive'] as bool?,
      isProxyConfigured: map['isProxyConfigured'] as bool?,
      isMockLocationEnabled: map['isMockLocationEnabled'] as bool?,
      timeManipulationOffsetMs: map['timeManipulationOffsetMs'] as int?,
    );
  }

  /// Converts this status to a [Map] for platform channel serialization.
  Map<String, dynamic> toMap() {
    return {
      'isVpnActive': isVpnActive,
      'isProxyConfigured': isProxyConfigured,
      'isMockLocationEnabled': isMockLocationEnabled,
      'timeManipulationOffsetMs': timeManipulationOffsetMs,
    };
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NetworkEnvironmentStatus &&
          runtimeType == other.runtimeType &&
          isVpnActive == other.isVpnActive &&
          isProxyConfigured == other.isProxyConfigured &&
          isMockLocationEnabled == other.isMockLocationEnabled &&
          timeManipulationOffsetMs == other.timeManipulationOffsetMs;

  @override
  int get hashCode => Object.hash(
        isVpnActive,
        isProxyConfigured,
        isMockLocationEnabled,
        timeManipulationOffsetMs,
      );
}
