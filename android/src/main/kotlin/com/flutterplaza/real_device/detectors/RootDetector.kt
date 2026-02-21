package com.flutterplaza.real_device.detectors

import java.io.File

object RootDetector {

    fun isRooted(): Boolean {
        return checkSuBinary() ||
                checkRootManagementApps() ||
                checkDangerousProps() ||
                checkRWSystem() ||
                checkBusybox() ||
                checkMagisk()
    }

    private fun checkSuBinary(): Boolean {
        val paths = arrayOf(
            "/system/xbin/su",
            "/system/bin/su",
            "/sbin/su",
            "/system/su",
            "/system/bin/.ext/.su",
            "/system/usr/we-need-root/su",
            "/cache/su",
            "/data/su",
            "/dev/su"
        )
        return paths.any { File(it).exists() }
    }

    private fun checkRootManagementApps(): Boolean {
        val packages = arrayOf(
            "com.noshufou.android.su",
            "com.thirdparty.superuser",
            "eu.chainfire.supersu",
            "com.koushikdutta.superuser",
            "com.zachspong.temprootremovejb",
            "com.ramdroid.appquarantine",
            "com.topjohnwu.magisk",
            "me.phh.superuser",
            "com.kingouser.com"
        )
        val paths = System.getenv("PATH")?.split(":") ?: return false
        for (pkg in packages) {
            val pkgPath = "/data/data/$pkg"
            if (File(pkgPath).exists()) return true
        }
        // Also check if su is in PATH directories
        for (path in paths) {
            if (File("$path/su").exists()) return true
        }
        return false
    }

    private fun checkDangerousProps(): Boolean {
        return try {
            val process = Runtime.getRuntime().exec(arrayOf("getprop", "ro.debuggable"))
            val result = process.inputStream.bufferedReader().readText().trim()
            process.waitFor()
            result == "1"
        } catch (_: Exception) {
            false
        }
    }

    private fun checkRWSystem(): Boolean {
        return try {
            val process = Runtime.getRuntime().exec(arrayOf("mount"))
            val output = process.inputStream.bufferedReader().readText()
            process.waitFor()
            output.lines().any { line ->
                line.contains(" /system") && line.contains("rw")
            }
        } catch (_: Exception) {
            false
        }
    }

    private fun checkBusybox(): Boolean {
        val paths = arrayOf(
            "/system/xbin/busybox",
            "/system/bin/busybox",
            "/sbin/busybox"
        )
        return paths.any { File(it).exists() }
    }

    private fun checkMagisk(): Boolean {
        val magiskPaths = arrayOf(
            "/sbin/.magisk",
            "/cache/.disable_magisk",
            "/dev/.magisk.unblock",
            "/cache/magisk.log",
            "/data/adb/magisk",
            "/data/adb/magisk.img",
            "/data/adb/magisk.db"
        )
        return magiskPaths.any { File(it).exists() }
    }
}
