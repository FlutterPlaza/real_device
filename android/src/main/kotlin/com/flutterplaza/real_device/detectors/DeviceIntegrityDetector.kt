package com.flutterplaza.real_device.detectors

import android.content.Context
import android.os.Build
import android.provider.Settings
import com.google.android.play.core.integrity.IntegrityManagerFactory
import com.google.android.play.core.integrity.IntegrityTokenRequest
import io.flutter.plugin.common.MethodChannel
import java.io.File

object DeviceIntegrityDetector {

    fun isDeveloperOptionsEnabled(context: Context): Boolean {
        return try {
            Settings.Global.getInt(
                context.contentResolver,
                Settings.Global.DEVELOPMENT_SETTINGS_ENABLED,
                0
            ) != 0
        } catch (_: Exception) {
            false
        }
    }

    fun isAdbEnabled(context: Context): Boolean {
        return try {
            Settings.Global.getInt(
                context.contentResolver,
                Settings.Global.ADB_ENABLED,
                0
            ) != 0
        } catch (_: Exception) {
            false
        }
    }

    fun isBootloaderUnlocked(): Boolean {
        return try {
            val verifiedBootState = getSystemProperty("ro.boot.verifiedbootstate")
            val oemUnlockAllowed = getSystemProperty("sys.oem_unlock_allowed")
            verifiedBootState == "orange" || oemUnlockAllowed == "1"
        } catch (_: Exception) {
            false
        }
    }

    fun isCustomRom(): Boolean {
        return checkTestKeys() || checkKnownRomSignatures()
    }

    fun isSeLinuxEnforcing(): Boolean {
        return try {
            val file = File("/sys/fs/selinux/enforce")
            if (file.exists()) {
                file.readText().trim() == "1"
            } else {
                // If SELinux filesystem doesn't exist, we can't determine
                true
            }
        } catch (_: Exception) {
            true
        }
    }

    fun getPlayIntegrityToken(context: Context, result: MethodChannel.Result) {
        try {
            val integrityManager = IntegrityManagerFactory.create(context)
            val request = IntegrityTokenRequest.builder()
                .setNonce(System.currentTimeMillis().toString())
                .build()
            integrityManager.requestIntegrityToken(request)
                .addOnSuccessListener { response ->
                    result.success(response.token())
                }
                .addOnFailureListener { e ->
                    result.success(null)
                }
        } catch (_: Exception) {
            result.success(null)
        }
    }

    private fun checkTestKeys(): Boolean {
        return Build.TAGS?.contains("test-keys") == true
    }

    private fun checkKnownRomSignatures(): Boolean {
        val romIndicators = arrayOf(
            "lineage", "cyanogen", "resurrection", "paranoid", "aokp",
            "slim", "carbon", "liquid", "mokee", "dirty", "havoc",
            "pixel experience", "evolution"
        )
        val displayId = Build.DISPLAY.lowercase()
        val fingerprint = Build.FINGERPRINT.lowercase()
        return romIndicators.any { rom ->
            displayId.contains(rom) || fingerprint.contains(rom)
        }
    }

    private fun getSystemProperty(key: String): String? {
        return try {
            val process = Runtime.getRuntime().exec(arrayOf("getprop", key))
            val result = process.inputStream.bufferedReader().readText().trim()
            process.waitFor()
            result.ifEmpty { null }
        } catch (_: Exception) {
            null
        }
    }
}
