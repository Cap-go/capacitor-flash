// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorFlash",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorFlash",
            targets: ["CapacitorFlashPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "CapacitorFlashPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/CapacitorFlashPlugin"),
        .testTarget(
            name: "CapacitorFlashPluginTests",
            dependencies: ["CapacitorFlashPlugin"],
            path: "ios/Tests/CapacitorFlashPluginTests")
    ]
)
