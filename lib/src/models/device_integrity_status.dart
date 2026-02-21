/// Status of device integrity checks.
class DeviceIntegrityStatus {
  final bool? isRooted;
  final bool? isJailbroken;
  final bool? isEmulator;
  final bool? isSimulator;
  final bool? isDeveloperOptionsEnabled;
  final bool? isAdbEnabled;
  final bool? isBootloaderUnlocked;
  final bool? isCustomRom;
  final bool? isSeLinuxEnforcing;

  const DeviceIntegrityStatus({
    this.isRooted,
    this.isJailbroken,
    this.isEmulator,
    this.isSimulator,
    this.isDeveloperOptionsEnabled,
    this.isAdbEnabled,
    this.isBootloaderUnlocked,
    this.isCustomRom,
    this.isSeLinuxEnforcing,
  });

  /// Returns `true` if no integrity issues were detected.
  /// Fields that are `null` (skipped/not applicable) are ignored.
  bool get isSecure {
    final threats = [
      isRooted,
      isJailbroken,
      isEmulator,
      isSimulator,
      isDeveloperOptionsEnabled,
      isAdbEnabled,
      isBootloaderUnlocked,
      isCustomRom,
    ];
    // Any true value means a threat was detected
    if (threats.any((v) => v == true)) return false;
    // SELinux not enforcing is a threat
    if (isSeLinuxEnforcing == false) return false;
    return true;
  }

  factory DeviceIntegrityStatus.fromMap(Map<String, dynamic> map) {
    return DeviceIntegrityStatus(
      isRooted: map['isRooted'] as bool?,
      isJailbroken: map['isJailbroken'] as bool?,
      isEmulator: map['isEmulator'] as bool?,
      isSimulator: map['isSimulator'] as bool?,
      isDeveloperOptionsEnabled: map['isDeveloperOptionsEnabled'] as bool?,
      isAdbEnabled: map['isAdbEnabled'] as bool?,
      isBootloaderUnlocked: map['isBootloaderUnlocked'] as bool?,
      isCustomRom: map['isCustomRom'] as bool?,
      isSeLinuxEnforcing: map['isSeLinuxEnforcing'] as bool?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'isRooted': isRooted,
      'isJailbroken': isJailbroken,
      'isEmulator': isEmulator,
      'isSimulator': isSimulator,
      'isDeveloperOptionsEnabled': isDeveloperOptionsEnabled,
      'isAdbEnabled': isAdbEnabled,
      'isBootloaderUnlocked': isBootloaderUnlocked,
      'isCustomRom': isCustomRom,
      'isSeLinuxEnforcing': isSeLinuxEnforcing,
    };
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DeviceIntegrityStatus &&
          runtimeType == other.runtimeType &&
          isRooted == other.isRooted &&
          isJailbroken == other.isJailbroken &&
          isEmulator == other.isEmulator &&
          isSimulator == other.isSimulator &&
          isDeveloperOptionsEnabled == other.isDeveloperOptionsEnabled &&
          isAdbEnabled == other.isAdbEnabled &&
          isBootloaderUnlocked == other.isBootloaderUnlocked &&
          isCustomRom == other.isCustomRom &&
          isSeLinuxEnforcing == other.isSeLinuxEnforcing;

  @override
  int get hashCode => Object.hash(
        isRooted,
        isJailbroken,
        isEmulator,
        isSimulator,
        isDeveloperOptionsEnabled,
        isAdbEnabled,
        isBootloaderUnlocked,
        isCustomRom,
        isSeLinuxEnforcing,
      );
}
