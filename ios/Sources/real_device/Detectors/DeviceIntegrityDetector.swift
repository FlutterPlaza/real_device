import Foundation
import Flutter
import DeviceCheck

class DeviceIntegrityDetector {

    static func getDeviceCheckToken(result: @escaping FlutterResult) {
        if #available(iOS 11.0, *) {
            let device = DCDevice.current
            guard device.isSupported else {
                result(nil)
                return
            }
            device.generateToken { data, error in
                if let tokenData = data {
                    result(tokenData.base64EncodedString())
                } else {
                    result(nil)
                }
            }
        } else {
            result(nil)
        }
    }

    static func getAppAttestKeyId(result: @escaping FlutterResult) {
        if #available(iOS 14.0, *) {
            let service = DCAppAttestService.shared
            guard service.isSupported else {
                result(nil)
                return
            }
            service.generateKey { keyId, error in
                result(keyId)
            }
        } else {
            result(nil)
        }
    }
}
