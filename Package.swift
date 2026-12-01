// swift-tools-version:5.3
import PackageDescription

let package = Package(
    name: "SmartpoliceMaps",
    platforms: [.iOS(.v12)],
    products: [.library(name: "SmartpoliceMaps", targets: ["SmartpoliceMaps", "Map4dMap"])],
    targets: [
        .binaryTarget(
            name: "Map4dMap",
            url: "https://github.com/map4d/smartpolice-map-ios-sdk/releases/download/1.0.2/SmartpoliceMaps-1.0.2.xcframework.zip",
            checksum: "6bfe2c7ca1865a57a9699d39e6e509c1a96a4bf3e19a27da26dcaff00100e39c"
        ),
        .target(
            name: "SmartpoliceMaps",
            dependencies: ["Map4dMap"],
            publicHeadersPath: "include"
        )
    ]
)
