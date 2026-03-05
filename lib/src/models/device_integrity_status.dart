/// Status of device integrity checks.
class DeviceIntegrityStatus {
  /// Whether the device is rooted (Android).
  final bool? isRooted;

  /// Whether the device is jailbroken (iOS).
  final bool? isJailbroken;

  /// Whether the app is running on an emulator (Android).
  final bool? isEmulator;

  /// Whether the app is running on a simulator (iOS).
  final bool? isSimulator;

  /// Whether developer options are enabled (Android).
  final bool? isDeveloperOptionsEnabled;

  /// Whether ADB (Android Debug Bridge) is enabled.
  final bool? isAdbEnabled;

  /// Whether the bootloader is unlocked (Android).
  final bool? isBootloaderUnlocked;

  /// Whether the device is running a custom ROM (Android).
  final bool? isCustomRom;

  /// Whether SELinux is in enforcing mode (Android).
  final bool? isSeLinuxEnforcing;

  /// Creates a [DeviceIntegrityStatus] with the given check results.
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

  /// Creates a [DeviceIntegrityStatus] from a platform channel [map].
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

  /// Converts this status to a [Map] for platform channel serialization.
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
