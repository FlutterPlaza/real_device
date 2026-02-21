/// Method channel name used for communication between Dart and native platforms.
const String kMethodChannelName = 'com.flutterplaza.real_device_methods';

// Batch method
const String kMethodGetSecurityReport = 'getSecurityReport';

// Device Integrity methods
const String kMethodIsRooted = 'isRooted';
const String kMethodIsJailbroken = 'isJailbroken';
const String kMethodIsEmulator = 'isEmulator';
const String kMethodIsSimulator = 'isSimulator';
const String kMethodIsDeveloperOptionsEnabled = 'isDeveloperOptionsEnabled';
const String kMethodIsAdbEnabled = 'isAdbEnabled';
const String kMethodIsBootloaderUnlocked = 'isBootloaderUnlocked';
const String kMethodIsCustomRom = 'isCustomRom';
const String kMethodIsSeLinuxEnforcing = 'isSeLinuxEnforcing';
const String kMethodGetPlayIntegrityToken = 'getPlayIntegrityToken';
const String kMethodGetDeviceCheckToken = 'getDeviceCheckToken';
const String kMethodGetAppAttestKeyId = 'getAppAttestKeyId';

// App Tampering methods
const String kMethodIsSignatureValid = 'isSignatureValid';
const String kMethodIsHookingFrameworkDetected = 'isHookingFrameworkDetected';
const String kMethodIsDebuggerAttached = 'isDebuggerAttached';
const String kMethodIsAppCloned = 'isAppCloned';
const String kMethodIsCodeInjectionDetected = 'isCodeInjectionDetected';

// Network & Environment methods
const String kMethodIsVpnActive = 'isVpnActive';
const String kMethodIsProxyConfigured = 'isProxyConfigured';
const String kMethodIsMockLocationEnabled = 'isMockLocationEnabled';
const String kMethodTimeManipulationOffsetMs = 'timeManipulationOffsetMs';

// Biometric & Identity methods
const String kMethodIsBiometricHardwarePresent = 'isBiometricHardwarePresent';
const String kMethodIsBiometricEnrolled = 'isBiometricEnrolled';
const String kMethodIsDevicePasscodeSet = 'isDevicePasscodeSet';
const String kMethodIsSimPresent = 'isSimPresent';
const String kMethodHasMultipleUserProfiles = 'hasMultipleUserProfiles';

// Hardware methods
const String kMethodHasExternalInputDevices = 'hasExternalInputDevices';
const String kMethodIsNfcEnabled = 'isNfcEnabled';
const String kMethodIsCameraAuthentic = 'isCameraAuthentic';
