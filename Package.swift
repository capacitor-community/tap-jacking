// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapacitorCommunityTapJacking",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapacitorCommunityTapJacking",
            targets: ["CapacitorTapJackingPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "CapacitorTapJackingPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/CapacitorTapJackingPlugin"),
        .testTarget(
            name: "CapacitorTapJackingPluginTests",
            dependencies: ["CapacitorTapJackingPlugin"],
            path: "ios/Tests/CapacitorTapJackingPluginTests")
    ]
)
