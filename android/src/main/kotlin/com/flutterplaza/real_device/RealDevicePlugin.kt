package com.flutterplaza.real_device

import android.content.Context
import com.flutterplaza.real_device.detectors.*
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result

class RealDevicePlugin : FlutterPlugin, MethodCallHandler {

    private lateinit var channel: MethodChannel
    private lateinit var context: Context

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel = MethodChannel(binding.binaryMessenger, "com.flutterplaza.real_device_methods")
        channel.setMethodCallHandler(this)
        context = binding.applicationContext
    }

    override fun onMethodCall(call: MethodCall, result: Result) {
        when (call.method) {
            // Batch
            "getSecurityReport" -> handleGetSecurityReport(call, result)

            // Device Integrity
            "isRooted" -> result.success(RootDetector.isRooted())
            "isJailbroken" -> result.success(false) // iOS only
            "isEmulator" -> result.success(EmulatorDetector.isEmulator(context))
            "isSimulator" -> result.success(false) // iOS only
            "isDeveloperOptionsEnabled" ->
                result.success(DeviceIntegrityDetector.isDeveloperOptionsEnabled(context))
            "isAdbEnabled" ->
                result.success(DeviceIntegrityDetector.isAdbEnabled(context))
            "isBootloaderUnlocked" ->
                result.success(DeviceIntegrityDetector.isBootloaderUnlocked())
            "isCustomRom" ->
                result.success(DeviceIntegrityDetector.isCustomRom())
            "isSeLinuxEnforcing" ->
                result.success(DeviceIntegrityDetector.isSeLinuxEnforcing())
            "getPlayIntegrityToken" ->
                DeviceIntegrityDetector.getPlayIntegrityToken(context, result)
            "getDeviceCheckToken" -> result.success(null) // iOS only
            "getAppAttestKeyId" -> result.success(null) // iOS only

            // App Tampering
            "isSignatureValid" ->
                result.success(AppTamperingDetector.isSignatureValid(context))
            "isHookingFrameworkDetected" ->
                result.success(AppTamperingDetector.isHookingFrameworkDetected(context))
            "isDebuggerAttached" ->
                result.success(AppTamperingDetector.isDebuggerAttached())
            "isAppCloned" ->
                result.success(AppTamperingDetector.isAppCloned(context))
            "isCodeInjectionDetected" ->
                result.success(AppTamperingDetector.isCodeInjectionDetected())

            // Network & Environment
            "isVpnActive" ->
                result.success(NetworkSecurityDetector.isVpnActive(context))
            "isProxyConfigured" ->
                result.success(NetworkSecurityDetector.isProxyConfigured(context))
            "isMockLocationEnabled" ->
                result.success(NetworkSecurityDetector.isMockLocationEnabled(context))
            "timeManipulationOffsetMs" ->
                result.success(NetworkSecurityDetector.timeManipulationOffsetMs())

            // Biometric & Identity
            "isBiometricHardwarePresent" ->
                result.success(BiometricDetector.isBiometricHardwarePresent(context))
            "isBiometricEnrolled" ->
                result.success(BiometricDetector.isBiometricEnrolled(context))
            "isDevicePasscodeSet" ->
                result.success(BiometricDetector.isDevicePasscodeSet(context))
            "isSimPresent" ->
                result.success(BiometricDetector.isSimPresent(context))
            "hasMultipleUserProfiles" ->
                result.success(BiometricDetector.hasMultipleUserProfiles())

            // Hardware
            "hasExternalInputDevices" ->
                result.success(HardwareDetector.hasExternalInputDevices(context))
            "isNfcEnabled" ->
                result.success(HardwareDetector.isNfcEnabled(context))
            "isCameraAuthentic" ->
                result.success(HardwareDetector.isCameraAuthentic(context))

            else -> result.notImplemented()
        }
    }

    private fun handleGetSecurityReport(call: MethodCall, result: Result) {
        val skipChecks = (call.argument<List<String>>("skipChecks") ?: emptyList()).toSet()
        val skipDeviceIntegrity = call.argument<Boolean>("skipDeviceIntegrity") ?: false
        val skipAppTampering = call.argument<Boolean>("skipAppTampering") ?: false
        val skipNetworkEnvironment = call.argument<Boolean>("skipNetworkEnvironment") ?: false
        val skipBiometricIdentity = call.argument<Boolean>("skipBiometricIdentity") ?: false
        val skipHardware = call.argument<Boolean>("skipHardware") ?: false

        val report = HashMap<String, Any?>()

        // Device Integrity
        if (!skipDeviceIntegrity) {
            if ("isRooted" !in skipChecks)
                report["isRooted"] = RootDetector.isRooted()
            if ("isJailbroken" !in skipChecks)
                report["isJailbroken"] = false
            if ("isEmulator" !in skipChecks)
                report["isEmulator"] = EmulatorDetector.isEmulator(context)
            if ("isSimulator" !in skipChecks)
                report["isSimulator"] = false
            if ("isDeveloperOptionsEnabled" !in skipChecks)
                report["isDeveloperOptionsEnabled"] =
                    DeviceIntegrityDetector.isDeveloperOptionsEnabled(context)
            if ("isAdbEnabled" !in skipChecks)
                report["isAdbEnabled"] = DeviceIntegrityDetector.isAdbEnabled(context)
            if ("isBootloaderUnlocked" !in skipChecks)
                report["isBootloaderUnlocked"] = DeviceIntegrityDetector.isBootloaderUnlocked()
            if ("isCustomRom" !in skipChecks)
                report["isCustomRom"] = DeviceIntegrityDetector.isCustomRom()
            if ("isSeLinuxEnforcing" !in skipChecks)
                report["isSeLinuxEnforcing"] = DeviceIntegrityDetector.isSeLinuxEnforcing()
        }

        // App Tampering
        if (!skipAppTampering) {
            if ("isSignatureValid" !in skipChecks)
                report["isSignatureValid"] = AppTamperingDetector.isSignatureValid(context)
            if ("isHookingFrameworkDetected" !in skipChecks)
                report["isHookingFrameworkDetected"] =
                    AppTamperingDetector.isHookingFrameworkDetected(context)
            if ("isDebuggerAttached" !in skipChecks)
                report["isDebuggerAttached"] = AppTamperingDetector.isDebuggerAttached()
            if ("isAppCloned" !in skipChecks)
                report["isAppCloned"] = AppTamperingDetector.isAppCloned(context)
            if ("isCodeInjectionDetected" !in skipChecks)
                report["isCodeInjectionDetected"] =
                    AppTamperingDetector.isCodeInjectionDetected()
        }

        // Network & Environment
        if (!skipNetworkEnvironment) {
            if ("isVpnActive" !in skipChecks)
                report["isVpnActive"] = NetworkSecurityDetector.isVpnActive(context)
            if ("isProxyConfigured" !in skipChecks)
                report["isProxyConfigured"] = NetworkSecurityDetector.isProxyConfigured(context)
            if ("isMockLocationEnabled" !in skipChecks)
                report["isMockLocationEnabled"] =
                    NetworkSecurityDetector.isMockLocationEnabled(context)
            if ("timeManipulationOffsetMs" !in skipChecks)
                report["timeManipulationOffsetMs"] =
                    NetworkSecurityDetector.timeManipulationOffsetMs()
        }

        // Biometric & Identity
        if (!skipBiometricIdentity) {
            if ("isBiometricHardwarePresent" !in skipChecks)
                report["isBiometricHardwarePresent"] =
                    BiometricDetector.isBiometricHardwarePresent(context)
            if ("isBiometricEnrolled" !in skipChecks)
                report["isBiometricEnrolled"] = BiometricDetector.isBiometricEnrolled(context)
            if ("isDevicePasscodeSet" !in skipChecks)
                report["isDevicePasscodeSet"] = BiometricDetector.isDevicePasscodeSet(context)
            if ("isSimPresent" !in skipChecks)
                report["isSimPresent"] = BiometricDetector.isSimPresent(context)
            if ("hasMultipleUserProfiles" !in skipChecks)
                report["hasMultipleUserProfiles"] = BiometricDetector.hasMultipleUserProfiles()
        }

        // Hardware
        if (!skipHardware) {
            if ("hasExternalInputDevices" !in skipChecks)
                report["hasExternalInputDevices"] =
                    HardwareDetector.hasExternalInputDevices(context)
            if ("isNfcEnabled" !in skipChecks)
                report["isNfcEnabled"] = HardwareDetector.isNfcEnabled(context)
            if ("isCameraAuthentic" !in skipChecks)
                report["isCameraAuthentic"] = HardwareDetector.isCameraAuthentic(context)
        }

        result.success(report)
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
    }
}
