/// Status of biometric and identity checks.
class BiometricIdentityStatus {
  final bool? isBiometricHardwarePresent;
  final bool? isBiometricEnrolled;
  final bool? isDevicePasscodeSet;
  final bool? isSimPresent;
  final bool? hasMultipleUserProfiles;

  const BiometricIdentityStatus({
    this.isBiometricHardwarePresent,
    this.isBiometricEnrolled,
    this.isDevicePasscodeSet,
    this.isSimPresent,
    this.hasMultipleUserProfiles,
  });

  /// Returns `true` if biometric/identity checks indicate a secure state.
  /// Fields that are `null` (skipped/not applicable) are ignored.
  bool get isSecure {
    if (hasMultipleUserProfiles == true) return false;
    return true;
  }

  factory BiometricIdentityStatus.fromMap(Map<String, dynamic> map) {
    return BiometricIdentityStatus(
      isBiometricHardwarePresent: map['isBiometricHardwarePresent'] as bool?,
      isBiometricEnrolled: map['isBiometricEnrolled'] as bool?,
      isDevicePasscodeSet: map['isDevicePasscodeSet'] as bool?,
      isSimPresent: map['isSimPresent'] as bool?,
      hasMultipleUserProfiles: map['hasMultipleUserProfiles'] as bool?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'isBiometricHardwarePresent': isBiometricHardwarePresent,
      'isBiometricEnrolled': isBiometricEnrolled,
      'isDevicePasscodeSet': isDevicePasscodeSet,
      'isSimPresent': isSimPresent,
      'hasMultipleUserProfiles': hasMultipleUserProfiles,
    };
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BiometricIdentityStatus &&
          runtimeType == other.runtimeType &&
          isBiometricHardwarePresent == other.isBiometricHardwarePresent &&
          isBiometricEnrolled == other.isBiometricEnrolled &&
          isDevicePasscodeSet == other.isDevicePasscodeSet &&
          isSimPresent == other.isSimPresent &&
          hasMultipleUserProfiles == other.hasMultipleUserProfiles;

  @override
  int get hashCode => Object.hash(
        isBiometricHardwarePresent,
        isBiometricEnrolled,
        isDevicePasscodeSet,
        isSimPresent,
        hasMultipleUserProfiles,
      );
}
