import Flutter
import UIKit

@objc(RealDevicePlugin)
public class RealDevicePlugin: NSObject, FlutterPlugin {

    public static func register(with registrar: FlutterPluginRegistrar) {
        let channel = FlutterMethodChannel(
            name: "com.flutterplaza.real_device_methods",
            binaryMessenger: registrar.messenger()
        )
        let instance = RealDevicePlugin()
        registrar.addMethodCallDelegate(instance, channel: channel)
    }

    public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {

        // Batch
        case "getSecurityReport":
            handleGetSecurityReport(call: call, result: result)

        // Device Integrity
        case "isRooted":
            result(false) // Android only
        case "isJailbroken":
            result(JailbreakDetector.isJailbroken())
        case "isEmulator":
            result(false) // Android only
        case "isSimulator":
            result(SimulatorDetector.isSimulator())
        case "isDeveloperOptionsEnabled":
            result(false) // Android only
        case "isAdbEnabled":
            result(false) // Android only
        case "isBootloaderUnlocked":
            result(false) // Android only
        case "isCustomRom":
            result(false) // Android only
        case "isSeLinuxEnforcing":
            result(true) // Android only, default to secure
        case "getPlayIntegrityToken":
            result(nil) // Android only
        case "getDeviceCheckToken":
            DeviceIntegrityDetector.getDeviceCheckToken(result: result)
        case "getAppAttestKeyId":
            DeviceIntegrityDetector.getAppAttestKeyId(result: result)

        // App Tampering
        case "isSignatureValid":
            result(AppTamperingDetector.isSignatureValid())
        case "isHookingFrameworkDetected":
            result(AppTamperingDetector.isHookingFrameworkDetected())
        case "isDebuggerAttached":
            result(AppTamperingDetector.isDebuggerAttached())
        case "isAppCloned":
            result(false) // Not applicable on iOS
        case "isCodeInjectionDetected":
            result(AppTamperingDetector.isCodeInjectionDetected())

        // Network & Environment
        case "isVpnActive":
            result(NetworkSecurityDetector.isVpnActive())
        case "isProxyConfigured":
            result(NetworkSecurityDetector.isProxyConfigured())
        case "isMockLocationEnabled":
            result(NetworkSecurityDetector.isMockLocationEnabled())
        case "timeManipulationOffsetMs":
            result(NetworkSecurityDetector.timeManipulationOffsetMs())

        // Biometric & Identity
        case "isBiometricHardwarePresent":
            result(BiometricDetector.isBiometricHardwarePresent())
        case "isBiometricEnrolled":
            result(BiometricDetector.isBiometricEnrolled())
        case "isDevicePasscodeSet":
            result(BiometricDetector.isDevicePasscodeSet())
        case "isSimPresent":
            result(BiometricDetector.isSimPresent())
        case "hasMultipleUserProfiles":
            result(false) // Not applicable on iOS

        // Hardware
        case "hasExternalInputDevices":
            result(HardwareDetector.hasExternalInputDevices())
        case "isNfcEnabled":
            result(HardwareDetector.isNfcEnabled())
        case "isCameraAuthentic":
            result(HardwareDetector.isCameraAuthentic())

        default:
            result(FlutterMethodNotImplemented)
        }
    }

    private func handleGetSecurityReport(call: FlutterMethodCall, result: @escaping FlutterResult) {
        let args = call.arguments as? [String: Any]
        let skipChecks = Set(args?["skipChecks"] as? [String] ?? [])
        let skipDeviceIntegrity = args?["skipDeviceIntegrity"] as? Bool ?? false
        let skipAppTampering = args?["skipAppTampering"] as? Bool ?? false
        let skipNetworkEnvironment = args?["skipNetworkEnvironment"] as? Bool ?? false
        let skipBiometricIdentity = args?["skipBiometricIdentity"] as? Bool ?? false
        let skipHardware = args?["skipHardware"] as? Bool ?? false

        var report: [String: Any?] = [:]

        // Device Integrity
        if !skipDeviceIntegrity {
            if !skipChecks.contains("isRooted") { report["isRooted"] = false }
            if !skipChecks.contains("isJailbroken") { report["isJailbroken"] = JailbreakDetector.isJailbroken() }
            if !skipChecks.contains("isEmulator") { report["isEmulator"] = false }
            if !skipChecks.contains("isSimulator") { report["isSimulator"] = SimulatorDetector.isSimulator() }
            if !skipChecks.contains("isDeveloperOptionsEnabled") { report["isDeveloperOptionsEnabled"] = false }
            if !skipChecks.contains("isAdbEnabled") { report["isAdbEnabled"] = false }
            if !skipChecks.contains("isBootloaderUnlocked") { report["isBootloaderUnlocked"] = false }
            if !skipChecks.contains("isCustomRom") { report["isCustomRom"] = false }
            if !skipChecks.contains("isSeLinuxEnforcing") { report["isSeLinuxEnforcing"] = true }
        }

        // App Tampering
        if !skipAppTampering {
            if !skipChecks.contains("isSignatureValid") { report["isSignatureValid"] = AppTamperingDetector.isSignatureValid() }
            if !skipChecks.contains("isHookingFrameworkDetected") { report["isHookingFrameworkDetected"] = AppTamperingDetector.isHookingFrameworkDetected() }
            if !skipChecks.contains("isDebuggerAttached") { report["isDebuggerAttached"] = AppTamperingDetector.isDebuggerAttached() }
            if !skipChecks.contains("isAppCloned") { report["isAppCloned"] = false }
            if !skipChecks.contains("isCodeInjectionDetected") { report["isCodeInjectionDetected"] = AppTamperingDetector.isCodeInjectionDetected() }
        }

        // Network & Environment
        if !skipNetworkEnvironment {
            if !skipChecks.contains("isVpnActive") { report["isVpnActive"] = NetworkSecurityDetector.isVpnActive() }
            if !skipChecks.contains("isProxyConfigured") { report["isProxyConfigured"] = NetworkSecurityDetector.isProxyConfigured() }
            if !skipChecks.contains("isMockLocationEnabled") { report["isMockLocationEnabled"] = NetworkSecurityDetector.isMockLocationEnabled() }
            if !skipChecks.contains("timeManipulationOffsetMs") { report["timeManipulationOffsetMs"] = NetworkSecurityDetector.timeManipulationOffsetMs() }
        }

        // Biometric & Identity
        if !skipBiometricIdentity {
            if !skipChecks.contains("isBiometricHardwarePresent") { report["isBiometricHardwarePresent"] = BiometricDetector.isBiometricHardwarePresent() }
            if !skipChecks.contains("isBiometricEnrolled") { report["isBiometricEnrolled"] = BiometricDetector.isBiometricEnrolled() }
            if !skipChecks.contains("isDevicePasscodeSet") { report["isDevicePasscodeSet"] = BiometricDetector.isDevicePasscodeSet() }
            if !skipChecks.contains("isSimPresent") { report["isSimPresent"] = BiometricDetector.isSimPresent() }
            if !skipChecks.contains("hasMultipleUserProfiles") { report["hasMultipleUserProfiles"] = false }
        }

        // Hardware
        if !skipHardware {
            if !skipChecks.contains("hasExternalInputDevices") { report["hasExternalInputDevices"] = HardwareDetector.hasExternalInputDevices() }
            if !skipChecks.contains("isNfcEnabled") { report["isNfcEnabled"] = HardwareDetector.isNfcEnabled() }
            if !skipChecks.contains("isCameraAuthentic") { report["isCameraAuthentic"] = HardwareDetector.isCameraAuthentic() }
        }

        result(report)
    }
}
