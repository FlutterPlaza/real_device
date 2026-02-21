/// Status of hardware-related checks.
class HardwareStatus {
  final bool? hasExternalInputDevices;
  final bool? isNfcEnabled;
  final bool? isCameraAuthentic;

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

  factory HardwareStatus.fromMap(Map<String, dynamic> map) {
    return HardwareStatus(
      hasExternalInputDevices: map['hasExternalInputDevices'] as bool?,
      isNfcEnabled: map['isNfcEnabled'] as bool?,
      isCameraAuthentic: map['isCameraAuthentic'] as bool?,
    );
  }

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
