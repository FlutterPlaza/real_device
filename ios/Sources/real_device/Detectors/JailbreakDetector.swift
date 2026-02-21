import Foundation
import UIKit

class JailbreakDetector {

    static func isJailbroken() -> Bool {
        return checkSuspiciousFiles() ||
               checkSandboxWriteTest() ||
               checkDyldInjection() ||
               checkSymbolicLinks()
    }

    private static func checkSuspiciousFiles() -> Bool {
        let paths = [
            "/Applications/Cydia.app",
            "/Applications/Sileo.app",
            "/Applications/Zebra.app",
            "/Library/MobileSubstrate/MobileSubstrate.dylib",
            "/bin/bash",
            "/usr/sbin/sshd",
            "/etc/apt",
            "/private/var/lib/apt/",
            "/usr/bin/ssh",
            "/usr/lib/system/libsystem_kernel.dylib",
            "/var/cache/apt",
            "/var/lib/cydia",
            "/var/log/syslog",
            "/bin/sh",
            "/usr/libexec/sftp-server",
            "/private/var/stash",
            "/private/var/lib/apt",
            "/private/var/tmp/cydia.log",
            "/private/var/mobile/Library/SBSettings/Themes"
        ]

        for path in paths {
            if FileManager.default.fileExists(atPath: path) {
                return true
            }
        }

        // Check if can open Cydia URL scheme
        if let url = URL(string: "cydia://package/com.example.package") {
            if UIApplication.shared.canOpenURL(url) {
                return true
            }
        }

        return false
    }

    private static func checkSandboxWriteTest() -> Bool {
        let testPath = "/private/jailbreak_test_\(UUID().uuidString)"
        do {
            try "test".write(toFile: testPath, atomically: true, encoding: .utf8)
            try FileManager.default.removeItem(atPath: testPath)
            return true // Should not be able to write outside sandbox
        } catch {
            return false
        }
    }

    private static func checkDyldInjection() -> Bool {
        if let envVar = ProcessInfo.processInfo.environment["DYLD_INSERT_LIBRARIES"] {
            return !envVar.isEmpty
        }
        return false
    }

    private static func checkSymbolicLinks() -> Bool {
        let symlinks = [
            "/Applications",
            "/Library/Ringtones",
            "/Library/Wallpaper",
            "/usr/arm-apple-darwin9",
            "/usr/include",
            "/usr/libexec",
            "/usr/share"
        ]

        for path in symlinks {
            var isSymlink: ObjCBool = false
            let exists = FileManager.default.fileExists(atPath: path, isDirectory: &isSymlink)
            if exists {
                do {
                    let attrs = try FileManager.default.attributesOfItem(atPath: path)
                    if let fileType = attrs[.type] as? FileAttributeType,
                       fileType == .typeSymbolicLink {
                        return true
                    }
                } catch {
                    continue
                }
            }
        }
        return false
    }
}
