// swift-tools-version:5.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "DJWCKNotificationChecker",
    platforms: [
        .iOS(.v13),
        .macOS(.v10_12),
        .tvOS(.v10)
    ],
    products: [
        .library(
            name: "DJWCKNotificationChecker",
            targets: ["DJWCKNotificationChecker"]),
    ],
    dependencies: [
        .package(url: "https://github.com/trevor-sonic/DJWCKConfig.git", from: "1.0.0"),
    ],
    targets: [
        // Targets are the basic building blocks of a package. A target can define a module or a test suite.
        // Targets can depend on other targets in this package, and on products in packages which this package depends on.
        .target(
            name: "DJWCKNotificationChecker",
            dependencies: [
                "DJWCKConfig"
        ]),
        .testTarget(
            name: "DJWCKNotificationCheckerTests",
            dependencies: ["DJWCKNotificationChecker"]),
    ]
)
