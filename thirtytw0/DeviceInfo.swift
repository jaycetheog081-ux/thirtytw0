
import UIKit

struct DeviceInfo {

    let identifier: String
    let name: String
    let version: String
    let architecture: String
    let is64Bit: Bool
    let isKnownDevice: Bool
    let isSupportedVersion: Bool

    var isJailbreakTarget: Bool {
        return !is64Bit &&
               isKnownDevice &&
               isSupportedVersion
    }

    static let supportedDevices: [String: String] = [
        "iPhone3,1": "iPhone 4",
        "iPhone3,2": "iPhone 4",
        "iPhone3,3": "iPhone 4",
        "iPhone4,1": "iPhone 4s",
        "iPhone5,1": "iPhone 5",
        "iPhone5,2": "iPhone 5",
        "iPhone5,3": "iPhone 5c",
        "iPhone5,4": "iPhone 5c",

        "iPad2,1": "iPad 2",
        "iPad2,2": "iPad 2",
        "iPad2,3": "iPad 2",
        "iPad2,4": "iPad 2",

        "iPad3,1": "iPad 3",
        "iPad3,2": "iPad 3",
        "iPad3,3": "iPad 3",

        "iPad3,4": "iPad 4",
        "iPad3,5": "iPad 4",
        "iPad3,6": "iPad 4",

        "iPad2,5": "iPad mini",
        "iPad2,6": "iPad mini",
        "iPad2,7": "iPad mini",

        "iPod5,1": "iPod touch 5"
    ]

    static func detect() -> DeviceInfo {

        var system = utsname()
        uname(&system)

        let identifier = withUnsafePointer(to: &system.machine) {
            $0.withMemoryRebound(to: CChar.self, capacity: 1) {
                String(cString: $0)
            }
        }

        let version = UIDevice.current.systemVersion
        let is64Bit = MemoryLayout<Int>.size == 8

        let parts = version.split(separator: ".")
        let major = Int(parts.first ?? "0") ?? 0

        let supportedVersion = major >= 7 && major <= 10

        return DeviceInfo(
            identifier: identifier,
            name: supportedDevices[identifier] ?? identifier,
            version: version,
            architecture: is64Bit ? "ARM64" : "ARMv7 / ARMv7s",
            is64Bit: is64Bit,
            isKnownDevice: supportedDevices[identifier] != nil,
            isSupportedVersion: supportedVersion
        )
    }
}
