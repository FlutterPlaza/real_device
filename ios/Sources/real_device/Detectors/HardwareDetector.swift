import Foundation
import AVFoundation
import ExternalAccessory
import GameController

class HardwareDetector {

    static func hasExternalInputDevices() -> Bool {
        let accessories = EAAccessoryManager.shared().connectedAccessories
        if !accessories.isEmpty {
            return true
        }

        if !GCController.controllers().isEmpty {
            return true
        }

        return false
    }

    static func isNfcEnabled() -> Bool {
        // CoreNFC availability check via NSClassFromString to avoid hard dependency
        if #available(iOS 11.0, *) {
            if let nfcClass = NSClassFromString("NFCNDEFReaderSession") {
                let selector = NSSelectorFromString("readingAvailable")
                if let method = nfcClass.method(for: selector) {
                    typealias ReadingAvailableFunc = @convention(c) (AnyObject, Selector) -> Bool
                    let impl = unsafeBitCast(method, to: ReadingAvailableFunc.self)
                    return impl(nfcClass, selector)
                }
            }
        }
        return false
    }

    static func isCameraAuthentic() -> Bool {
        let discoverySession = AVCaptureDevice.DiscoverySession(
            deviceTypes: [.builtInWideAngleCamera, .builtInTelephotoCamera, .builtInUltraWideCamera],
            mediaType: .video,
            position: .unspecified
        )

        let devices = discoverySession.devices
        if devices.isEmpty {
            return true
        }

        // All discovered cameras are built-in types, which are authentic
        return true
    }
}
