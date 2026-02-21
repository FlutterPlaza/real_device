package com.flutterplaza.real_device.detectors

import android.content.Context
import android.hardware.camera2.CameraCharacteristics
import android.hardware.camera2.CameraManager
import android.hardware.input.InputManager
import android.nfc.NfcAdapter
import android.view.InputDevice

object HardwareDetector {

    fun hasExternalInputDevices(context: Context): Boolean {
        return try {
            val inputManager = context.getSystemService(Context.INPUT_SERVICE)
                    as? InputManager ?: return false
            val deviceIds = inputManager.inputDeviceIds
            deviceIds.any { id ->
                val device = inputManager.getInputDevice(id)
                device != null && !device.isVirtual &&
                        (device.sources and InputDevice.SOURCE_KEYBOARD != 0 ||
                                device.sources and InputDevice.SOURCE_MOUSE != 0 ||
                                device.sources and InputDevice.SOURCE_GAMEPAD != 0) &&
                        isExternalDevice(device)
            }
        } catch (_: Exception) {
            false
        }
    }

    fun isNfcEnabled(context: Context): Boolean {
        return try {
            val nfcAdapter = NfcAdapter.getDefaultAdapter(context)
            nfcAdapter?.isEnabled == true
        } catch (_: Exception) {
            false
        }
    }

    fun isCameraAuthentic(context: Context): Boolean {
        return try {
            val cameraManager = context.getSystemService(Context.CAMERA_SERVICE) as? CameraManager
                ?: return true
            val cameraIds = cameraManager.cameraIdList
            if (cameraIds.isEmpty()) return true

            // Check if all cameras are physical (not virtual)
            for (id in cameraIds) {
                val characteristics = cameraManager.getCameraCharacteristics(id)
                val lensFacing = characteristics.get(CameraCharacteristics.LENS_FACING)
                // LENS_FACING should be FRONT or BACK for authentic cameras
                if (lensFacing == null) return false
                if (lensFacing != CameraCharacteristics.LENS_FACING_FRONT &&
                    lensFacing != CameraCharacteristics.LENS_FACING_BACK &&
                    lensFacing != CameraCharacteristics.LENS_FACING_EXTERNAL
                ) {
                    return false
                }
            }

            // Check for known virtual camera apps
            !hasVirtualCameraApp(context)
        } catch (_: Exception) {
            true
        }
    }

    private fun isExternalDevice(device: InputDevice): Boolean {
        // On API 27+, InputDevice has supportsSource, but isVirtual is the primary check
        // Non-built-in devices that are not virtual are external
        return try {
            // The device name often indicates if it's built-in
            val name = device.name.lowercase()
            !name.contains("built-in") && !name.contains("virtual")
        } catch (_: Exception) {
            false
        }
    }

    private fun hasVirtualCameraApp(context: Context): Boolean {
        val virtualCameraPackages = arrayOf(
            "com.ivymobi.virtualcamera",
            "com.lenzai.fakecamera",
            "com.manycam",
            "com.kinoni.epoccam",
            "com.iriun.webcam",
            "com.dev47apps.droidcam"
        )
        val pm = context.packageManager
        return virtualCameraPackages.any { pkg ->
            try {
                pm.getPackageInfo(pkg, 0)
                true
            } catch (_: Exception) {
                false
            }
        }
    }
}
