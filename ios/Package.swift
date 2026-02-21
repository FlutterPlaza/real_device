// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "real_device",
    platforms: [
        .iOS("12.0")
    ],
    products: [
        .library(name: "real-device", targets: ["real_device"])
    ],
    dependencies: [],
    targets: [
        .target(
            name: "real_device",
            dependencies: [],
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ]
        )
    ]
)
