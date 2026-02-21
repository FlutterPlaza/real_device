import Foundation

class SimulatorDetector {

    static func isSimulator() -> Bool {
        #if targetEnvironment(simulator)
        return true
        #else
        return checkEnvironmentVariables()
        #endif
    }

    private static func checkEnvironmentVariables() -> Bool {
        if let simulatorDevice = ProcessInfo.processInfo.environment["SIMULATOR_DEVICE_NAME"],
           !simulatorDevice.isEmpty {
            return true
        }
        if let simulatorRuntime = ProcessInfo.processInfo.environment["SIMULATOR_RUNTIME_VERSION"],
           !simulatorRuntime.isEmpty {
            return true
        }
        return false
    }
}
