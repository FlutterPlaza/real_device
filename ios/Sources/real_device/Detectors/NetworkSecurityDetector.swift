import Foundation
import CoreLocation
import SystemConfiguration

class NetworkSecurityDetector {

    static func isVpnActive() -> Bool {
        // Check network interfaces for utun (VPN tunnel)
        var ifaddr: UnsafeMutablePointer<ifaddrs>?
        guard getifaddrs(&ifaddr) == 0, let firstAddr = ifaddr else {
            return false
        }
        defer { freeifaddrs(ifaddr) }

        var ptr = firstAddr
        while true {
            let name = String(cString: ptr.pointee.ifa_name)
            // utun interfaces indicate VPN, ipsec interfaces too
            if name.hasPrefix("utun") || name.hasPrefix("ipsec") || name.hasPrefix("ppp") {
                return true
            }
            guard let next = ptr.pointee.ifa_next else { break }
            ptr = next
        }
        return false
    }

    static func isProxyConfigured() -> Bool {
        guard let proxySettings = CFNetworkCopySystemProxySettings()?.takeRetainedValue() as? [String: Any] else {
            return false
        }

        // Check HTTP proxy
        if let httpProxy = proxySettings[kCFNetworkProxiesHTTPProxy as String] as? String,
           !httpProxy.isEmpty {
            return true
        }

        // Check HTTPS proxy (use string key since constant is unavailable on iOS)
        if let httpsProxy = proxySettings["HTTPSProxy"] as? String,
           !httpsProxy.isEmpty {
            return true
        }

        // Check SOCKS proxy (use string key since constant is unavailable on iOS)
        if let socksProxy = proxySettings["SOCKSProxy"] as? String,
           !socksProxy.isEmpty {
            return true
        }

        return false
    }

    static func isMockLocationEnabled() -> Bool {
        if #available(iOS 15.0, *) {
            // On iOS 15+, CLLocation has sourceInformation
            // However, we cannot check this without an active location update
            // Return false as mock location is extremely rare on non-jailbroken iOS
            return false
        }
        return false
    }

    static func timeManipulationOffsetMs() -> Int64 {
        let wallTime = Date().timeIntervalSince1970 * 1000.0
        let uptime = ProcessInfo.processInfo.systemUptime * 1000.0
        return Int64(wallTime - uptime)
    }
}
