package com.flutterplaza.real_device.detectors

import android.content.Context
import android.net.ConnectivityManager
import android.net.NetworkCapabilities
import android.os.Build
import android.os.SystemClock
import android.provider.Settings

object NetworkSecurityDetector {

    fun isVpnActive(context: Context): Boolean {
        return try {
            val cm = context.getSystemService(Context.CONNECTIVITY_SERVICE) as? ConnectivityManager
                ?: return false
            val activeNetwork = cm.activeNetwork ?: return false
            val capabilities = cm.getNetworkCapabilities(activeNetwork) ?: return false
            capabilities.hasTransport(NetworkCapabilities.TRANSPORT_VPN)
        } catch (_: Exception) {
            false
        }
    }

    fun isProxyConfigured(context: Context): Boolean {
        return checkSystemProxy() || checkConnectivityProxy(context)
    }

    fun isMockLocationEnabled(context: Context): Boolean {
        return try {
            // Check the old setting (pre-API 23, still useful)
            @Suppress("DEPRECATION")
            val mockSetting = Settings.Secure.getString(
                context.contentResolver,
                Settings.Secure.ALLOW_MOCK_LOCATION
            )
            if (mockSetting == "1") return true

            // Check for mock location apps
            checkMockLocationApps(context)
        } catch (_: Exception) {
            false
        }
    }

    fun timeManipulationOffsetMs(): Long {
        // System.currentTimeMillis() can be changed by user
        // SystemClock.elapsedRealtime() cannot be changed
        // Compare the difference over a reference point
        val wallTime = System.currentTimeMillis()
        val uptime = SystemClock.elapsedRealtime()
        // Boot time estimated from wall clock
        val bootTimeWall = wallTime - uptime
        // A reasonable boot time should be recent (within last 365 days) and in the past
        // We return the raw offset for the consumer to interpret
        // The offset is: how far wall-clock boot-time deviates from a reasonable range
        // Simple approach: return difference between wall time and uptime-based estimate
        // If system time hasn't been manipulated, this should be fairly stable
        return wallTime - uptime
    }

    private fun checkSystemProxy(): Boolean {
        return try {
            val host = System.getProperty("http.proxyHost")
            !host.isNullOrEmpty()
        } catch (_: Exception) {
            false
        }
    }

    private fun checkConnectivityProxy(context: Context): Boolean {
        return try {
            val cm = context.getSystemService(Context.CONNECTIVITY_SERVICE) as? ConnectivityManager
                ?: return false
            val proxy = cm.defaultProxy
            proxy != null && !proxy.host.isNullOrEmpty()
        } catch (_: Exception) {
            false
        }
    }

    private fun checkMockLocationApps(context: Context): Boolean {
        return try {
            val pm = context.packageManager
            val packages = pm.getInstalledApplications(0)
            packages.any { appInfo ->
                try {
                    val appOpsManager = context.getSystemService(Context.APP_OPS_SERVICE)
                            as android.app.AppOpsManager
                    val mode = appOpsManager.checkOpNoThrow(
                        android.app.AppOpsManager.OPSTR_MOCK_LOCATION,
                        appInfo.uid,
                        appInfo.packageName
                    )
                    mode == android.app.AppOpsManager.MODE_ALLOWED
                } catch (_: Exception) {
                    false
                }
            }
        } catch (_: Exception) {
            false
        }
    }
}
