package com.flutterplaza.real_device.detectors

import android.content.Context
import android.content.pm.PackageManager
import android.os.Debug
import java.io.BufferedReader
import java.io.File
import java.io.FileReader
import java.net.Socket
import java.security.MessageDigest

object AppTamperingDetector {

    fun isSignatureValid(context: Context, expectedSignature: String? = null): Boolean {
        return try {
            val packageInfo = context.packageManager.getPackageInfo(
                context.packageName,
                PackageManager.GET_SIGNATURES
            )
            val signatures = packageInfo.signatures
            if (signatures.isNullOrEmpty()) return false
            if (expectedSignature == null) return true
            val sig = signatures[0]
            val md = MessageDigest.getInstance("SHA-256")
            val digest = md.digest(sig.toByteArray())
            val hexString = digest.joinToString("") { "%02x".format(it) }
            hexString.equals(expectedSignature, ignoreCase = true)
        } catch (_: Exception) {
            false
        }
    }

    fun isHookingFrameworkDetected(context: Context): Boolean {
        return checkFridaServer() ||
                checkFridaMaps() ||
                checkXposed() ||
                checkSubstrate()
    }

    fun isDebuggerAttached(): Boolean {
        return Debug.isDebuggerConnected() || Debug.waitingForDebugger()
    }

    fun isAppCloned(context: Context): Boolean {
        return try {
            val appPath = context.filesDir.absolutePath
            // Cloned apps typically run under a different user (e.g., user 999)
            appPath.contains("/user/999/") ||
                    appPath.contains("/parallel/") ||
                    appPath.contains("/dual/") ||
                    appPath.contains("/clone/")
        } catch (_: Exception) {
            false
        }
    }

    fun isCodeInjectionDetected(): Boolean {
        return try {
            val mapsFile = File("/proc/self/maps")
            if (!mapsFile.exists()) return false
            val reader = BufferedReader(FileReader(mapsFile))
            var injected = false
            reader.useLines { lines ->
                for (line in lines) {
                    if (line.endsWith(".so") &&
                        !line.contains("/system/") &&
                        !line.contains("/vendor/") &&
                        !line.contains("/data/app/") &&
                        !line.contains("/data/dalvik-cache/") &&
                        !line.contains("/apex/") &&
                        (line.contains("frida") ||
                                line.contains("xposed") ||
                                line.contains("substrate") ||
                                line.contains("inject"))
                    ) {
                        injected = true
                        return@useLines
                    }
                }
            }
            injected
        } catch (_: Exception) {
            false
        }
    }

    private fun checkFridaServer(): Boolean {
        return try {
            val socket = Socket("127.0.0.1", 27042)
            socket.close()
            true
        } catch (_: Exception) {
            false
        }
    }

    private fun checkFridaMaps(): Boolean {
        return try {
            val mapsFile = File("/proc/self/maps")
            if (!mapsFile.exists()) return false
            val content = mapsFile.readText()
            content.contains("frida") || content.contains("gadget")
        } catch (_: Exception) {
            false
        }
    }

    private fun checkXposed(): Boolean {
        return try {
            Class.forName("de.robv.android.xposed.XposedBridge")
            true
        } catch (_: ClassNotFoundException) {
            false
        }
    }

    private fun checkSubstrate(): Boolean {
        return try {
            Class.forName("com.saurik.substrate.MS")
            true
        } catch (_: ClassNotFoundException) {
            false
        }
    }
}
