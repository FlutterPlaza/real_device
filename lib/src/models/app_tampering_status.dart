/// Status of app tampering checks.
class AppTamperingStatus {
  /// Whether the app signature matches the expected value.
  final bool? isSignatureValid;

  /// Whether a hooking framework (e.g. Frida, Xposed) was detected.
  final bool? isHookingFrameworkDetected;

  /// Whether a debugger is attached to the process.
  final bool? isDebuggerAttached;

  /// Whether the app is running as a cloned/dual instance.
  final bool? isAppCloned;

  /// Whether code injection was detected.
  final bool? isCodeInjectionDetected;

  /// Creates an [AppTamperingStatus] with the given check results.
  const AppTamperingStatus({
    this.isSignatureValid,
    this.isHookingFrameworkDetected,
    this.isDebuggerAttached,
    this.isAppCloned,
    this.isCodeInjectionDetected,
  });

  /// Returns `true` if no tampering was detected.
  /// Fields that are `null` (skipped/not applicable) are ignored.
  bool get isSecure {
    if (isSignatureValid == false) return false;
    if (isHookingFrameworkDetected == true) return false;
    if (isDebuggerAttached == true) return false;
    if (isAppCloned == true) return false;
    if (isCodeInjectionDetected == true) return false;
    return true;
  }

  /// Creates an [AppTamperingStatus] from a platform channel [map].
  factory AppTamperingStatus.fromMap(Map<String, dynamic> map) {
    return AppTamperingStatus(
      isSignatureValid: map['isSignatureValid'] as bool?,
      isHookingFrameworkDetected: map['isHookingFrameworkDetected'] as bool?,
      isDebuggerAttached: map['isDebuggerAttached'] as bool?,
      isAppCloned: map['isAppCloned'] as bool?,
      isCodeInjectionDetected: map['isCodeInjectionDetected'] as bool?,
    );
  }

  /// Converts this status to a [Map] for platform channel serialization.
  Map<String, dynamic> toMap() {
    return {
      'isSignatureValid': isSignatureValid,
      'isHookingFrameworkDetected': isHookingFrameworkDetected,
      'isDebuggerAttached': isDebuggerAttached,
      'isAppCloned': isAppCloned,
      'isCodeInjectionDetected': isCodeInjectionDetected,
    };
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AppTamperingStatus &&
          runtimeType == other.runtimeType &&
          isSignatureValid == other.isSignatureValid &&
          isHookingFrameworkDetected == other.isHookingFrameworkDetected &&
          isDebuggerAttached == other.isDebuggerAttached &&
          isAppCloned == other.isAppCloned &&
          isCodeInjectionDetected == other.isCodeInjectionDetected;

  @override
  int get hashCode => Object.hash(
        isSignatureValid,
        isHookingFrameworkDetected,
        isDebuggerAttached,
        isAppCloned,
        isCodeInjectionDetected,
      );
}
