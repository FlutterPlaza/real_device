/// Status of hardware-related checks.
class HardwareStatus {
  /// Whether external input devices (keyboard, mouse) are connected.
  final bool? hasExternalInputDevices;

  /// Whether NFC is enabled on the device.
  final bool? isNfcEnabled;

  /// Whether the camera hardware appears authentic.
  final bool? isCameraAuthentic;

  /// Creates a [HardwareStatus] with the given check results.
  const HardwareStatus({
    this.hasExternalInputDevices,
    this.isNfcEnabled,
    this.isCameraAuthentic,
  });

  /// Returns `true` if no hardware anomalies were detected.
  /// Fields that are `null` (skipped/not applicable) are ignored.
  bool get isSecure {
    if (isCameraAuthentic == false) return false;
    return true;
  }

  /// Creates a [HardwareStatus] from a platform channel [map].
  factory HardwareStatus.fromMap(Map<String, dynamic> map) {
    return HardwareStatus(
      hasExternalInputDevices: map['hasExternalInputDevices'] as bool?,
      isNfcEnabled: map['isNfcEnabled'] as bool?,
      isCameraAuthentic: map['isCameraAuthentic'] as bool?,
    );
  }

  /// Converts this status to a [Map] for platform channel serialization.
  Map<String, dynamic> toMap() {
    return {
      'hasExternalInputDevices': hasExternalInputDevices,
      'isNfcEnabled': isNfcEnabled,
      'isCameraAuthentic': isCameraAuthentic,
    };
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HardwareStatus &&
          runtimeType == other.runtimeType &&
          hasExternalInputDevices == other.hasExternalInputDevices &&
          isNfcEnabled == other.isNfcEnabled &&
          isCameraAuthentic == other.isCameraAuthentic;

  @override
  int get hashCode => Object.hash(
        hasExternalInputDevices,
        isNfcEnabled,
        isCameraAuthentic,
      );
}
