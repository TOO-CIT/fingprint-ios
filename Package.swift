// swift-tools-version: 5.9
import PackageDescription

let version = "1.3.0"
let checksum = "6779b4f779e96e7b460771eefb8cb2708e7c5b7b695113519086e46e1c6ea31a"

let package = Package(
    name: "FingprintAgent",
    platforms: [.iOS(.v15)],
    products: [.library(name: "FingprintAgent", targets: ["FingprintAgent"])],
    targets: [
        .binaryTarget(
            name: "FingprintAgent",
            url: "https://cdn.fingprint.com/ios/1.3.0/FingprintAgent-1.3.0-6779b4f779e96e7b460771eefb8cb2708e7c5b7b695113519086e46e1c6ea31a.xcframework.zip",
            checksum: checksum
        )
    ]
)
