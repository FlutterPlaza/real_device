package com.flutterplaza.real_device.detectors

import android.content.Context
import android.app.KeyguardManager
import android.telephony.TelephonyManager
import androidx.biometric.BiometricManager
import java.io.File

object BiometricDetector {

    fun isBiometricHardwarePresent(context: Context): Boolean {
        return try {
            val biometricManager = BiometricManager.from(context)
            val result = biometricManager.canAuthenticate(
                BiometricManager.Authenticators.BIOMETRIC_WEAK
            )
            result != BiometricManager.BIOMETRIC_ERROR_NO_HARDWARE &&
                    result != BiometricManager.BIOMETRIC_ERROR_HW_UNAVAILABLE
        } catch (_: Exception) {
            false
        }
    }

    fun isBiometricEnrolled(context: Context): Boolean {
        return try {
            val biometricManager = BiometricManager.from(context)
            val result = biometricManager.canAuthenticate(
                BiometricManager.Authenticators.BIOMETRIC_WEAK
            )
            result == BiometricManager.BIOMETRIC_SUCCESS
        } catch (_: Exception) {
            false
        }
    }

    fun isDevicePasscodeSet(context: Context): Boolean {
        return try {
            val keyguardManager = context.getSystemService(Context.KEYGUARD_SERVICE)
                    as? KeyguardManager ?: return false
            keyguardManager.isDeviceSecure
        } catch (_: Exception) {
            false
        }
    }

    fun isSimPresent(context: Context): Boolean {
        return try {
            val telephonyManager = context.getSystemService(Context.TELEPHONY_SERVICE)
                    as? TelephonyManager ?: return false
            telephonyManager.simState != TelephonyManager.SIM_STATE_ABSENT
        } catch (_: Exception) {
            false
        }
    }

    fun hasMultipleUserProfiles(): Boolean {
        return try {
            val userDir = File("/data/user/")
            if (!userDir.exists()) return false
            val children = userDir.listFiles() ?: return false
            // user/0 is the primary user, anything else means multi-user
            children.size > 1
        } catch (_: Exception) {
            false
        }
    }
}
