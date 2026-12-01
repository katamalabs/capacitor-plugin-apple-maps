// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapacitorPluginAppleMaps",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapacitorPluginAppleMaps",
            targets: ["CapacitorAppleMapsPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "CapacitorAppleMapsPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/CapacitorAppleMapsPlugin"),
        .testTarget(
            name: "CapacitorAppleMapsPluginTests",
            dependencies: ["CapacitorAppleMapsPlugin"],
            path: "ios/Tests/CapacitorAppleMapsPluginTests")
    ]
)
