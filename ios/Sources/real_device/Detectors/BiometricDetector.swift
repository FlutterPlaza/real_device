import Foundation
import LocalAuthentication
import CoreTelephony

class BiometricDetector {

    static func isBiometricHardwarePresent() -> Bool {
        let context = LAContext()
        var error: NSError?
        let canEvaluate = context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error)
        if canEvaluate {
            return true
        }
        // Check the error — if it's "no enrolled biometrics" then hardware is present
        if let laError = error as? LAError {
            return laError.code == .biometryNotEnrolled
        }
        return false
    }

    static func isBiometricEnrolled() -> Bool {
        let context = LAContext()
        var error: NSError?
        return context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error)
    }

    static func isDevicePasscodeSet() -> Bool {
        let context = LAContext()
        var error: NSError?
        return context.canEvaluatePolicy(.deviceOwnerAuthentication, error: &error)
    }

    static func isSimPresent() -> Bool {
        let networkInfo = CTTelephonyNetworkInfo()
        if let carriers = networkInfo.serviceSubscriberCellularProviders {
            for (_, carrier) in carriers {
                if let mobileCountryCode = carrier.mobileCountryCode,
                   !mobileCountryCode.isEmpty {
                    return true
                }
            }
        }
        return false
    }
}
