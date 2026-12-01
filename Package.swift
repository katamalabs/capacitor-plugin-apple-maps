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
        .package(name: "capacitor-ios", path: "example-app/node_modules/@capacitor/ios")
    ],
    targets: [
        .target(
            name: "CapacitorAppleMapsPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor-ios")
            ],
            path: "ios/Sources/CapacitorAppleMapsPlugin"),
        .testTarget(
            name: "CapacitorAppleMapsPluginTests",
            dependencies: ["CapacitorAppleMapsPlugin"],
            path: "ios/Tests/CapacitorAppleMapsPluginTests")
    ]
)
