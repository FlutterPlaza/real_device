package com.flutterplaza.real_device.detectors

import android.content.Context
import android.hardware.Sensor
import android.hardware.SensorManager
import android.os.Build
import android.telephony.TelephonyManager

object EmulatorDetector {

    fun isEmulator(context: Context): Boolean {
        return checkBuildProperties() ||
                checkQemuProperties() ||
                checkTelephony(context) ||
                checkSensors(context)
    }

    private fun checkBuildProperties(): Boolean {
        return (Build.FINGERPRINT.startsWith("generic") ||
                Build.FINGERPRINT.startsWith("unknown") ||
                Build.MODEL.contains("google_sdk") ||
                Build.MODEL.contains("Emulator") ||
                Build.MODEL.contains("Android SDK built for x86") ||
                Build.MANUFACTURER.contains("Genymotion") ||
                Build.BRAND.startsWith("generic") && Build.DEVICE.startsWith("generic") ||
                Build.PRODUCT == "google_sdk" ||
                Build.PRODUCT == "sdk" ||
                Build.PRODUCT == "sdk_x86" ||
                Build.PRODUCT == "sdk_gphone_x86" ||
                Build.PRODUCT == "sdk_gphone64_arm64" ||
                Build.PRODUCT == "vbox86p" ||
                Build.PRODUCT == "emulator" ||
                Build.PRODUCT == "simulator" ||
                Build.HARDWARE.contains("goldfish") ||
                Build.HARDWARE.contains("ranchu") ||
                Build.BOARD == "unknown" ||
                Build.DEVICE == "generic" ||
                Build.HOST.startsWith("Build"))
    }

    private fun checkQemuProperties(): Boolean {
        return try {
            val process = Runtime.getRuntime().exec(arrayOf("getprop", "ro.kernel.qemu"))
            val result = process.inputStream.bufferedReader().readText().trim()
            process.waitFor()
            result == "1"
        } catch (_: Exception) {
            false
        }
    }

    private fun checkTelephony(context: Context): Boolean {
        return try {
            val tm = context.getSystemService(Context.TELEPHONY_SERVICE) as? TelephonyManager
            val networkOperatorName = tm?.networkOperatorName ?: ""
            networkOperatorName.equals("android", ignoreCase = true)
        } catch (_: Exception) {
            false
        }
    }

    private fun checkSensors(context: Context): Boolean {
        val sensorManager = context.getSystemService(Context.SENSOR_SERVICE) as? SensorManager
            ?: return true
        // Emulators typically have very few or no sensors
        val accelerometer = sensorManager.getDefaultSensor(Sensor.TYPE_ACCELEROMETER)
        val gyroscope = sensorManager.getDefaultSensor(Sensor.TYPE_GYROSCOPE)
        val magnetometer = sensorManager.getDefaultSensor(Sensor.TYPE_MAGNETIC_FIELD)
        // If all three physical sensors are missing, likely an emulator
        return accelerometer == null && gyroscope == null && magnetometer == null
    }
}
