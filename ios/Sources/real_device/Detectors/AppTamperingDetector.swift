import Foundation
import MachO

class AppTamperingDetector {

    static func isSignatureValid() -> Bool {
        // On iOS, check for App Store receipt
        guard let receiptURL = Bundle.main.appStoreReceiptURL else {
            return false
        }
        return FileManager.default.fileExists(atPath: receiptURL.path)
    }

    static func isHookingFrameworkDetected() -> Bool {
        return checkFridaDylib() ||
               checkSubstrateDylib() ||
               checkDyldInsertLibraries() ||
               checkLibertyLite()
    }

    static func isDebuggerAttached() -> Bool {
        var info = kinfo_proc()
        var mib: [Int32] = [CTL_KERN, KERN_PROC, KERN_PROC_PID, getpid()]
        var size = MemoryLayout<kinfo_proc>.stride
        let result = sysctl(&mib, UInt32(mib.count), &info, &size, nil, 0)
        guard result == 0 else { return false }
        return (info.kp_proc.p_flag & P_TRACED) != 0
    }

    static func isCodeInjectionDetected() -> Bool {
        let imageCount = _dyld_image_count()
        for i in 0..<imageCount {
            guard let imageName = _dyld_get_image_name(i) else { continue }
            let name = String(cString: imageName).lowercased()

            // Skip system libraries
            if name.hasPrefix("/usr/lib/") || name.hasPrefix("/system/") ||
               name.hasPrefix("/developer/") {
                continue
            }

            // Check for suspicious libraries
            let suspicious = ["frida", "cycript", "substrate", "inject",
                              "libcycript", "SSLKillSwitch", "tsprotector"]
            for keyword in suspicious {
                if name.contains(keyword.lowercased()) {
                    return true
                }
            }
        }
        return false
    }

    private static func checkFridaDylib() -> Bool {
        let imageCount = _dyld_image_count()
        for i in 0..<imageCount {
            guard let imageName = _dyld_get_image_name(i) else { continue }
            let name = String(cString: imageName).lowercased()
            if name.contains("frida") || name.contains("gadget") {
                return true
            }
        }
        return false
    }

    private static func checkSubstrateDylib() -> Bool {
        let imageCount = _dyld_image_count()
        for i in 0..<imageCount {
            guard let imageName = _dyld_get_image_name(i) else { continue }
            let name = String(cString: imageName).lowercased()
            if name.contains("substrate") || name.contains("substitute") {
                return true
            }
        }
        return false
    }

    private static func checkDyldInsertLibraries() -> Bool {
        if let envVar = ProcessInfo.processInfo.environment["DYLD_INSERT_LIBRARIES"] {
            return !envVar.isEmpty
        }
        return false
    }

    private static func checkLibertyLite() -> Bool {
        let imageCount = _dyld_image_count()
        for i in 0..<imageCount {
            guard let imageName = _dyld_get_image_name(i) else { continue }
            let name = String(cString: imageName).lowercased()
            if name.contains("libertylite") || name.contains("liberty") {
                return true
            }
        }
        return false
    }
}
