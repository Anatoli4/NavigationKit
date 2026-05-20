// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "NavigationKit",
    platforms: [
        .iOS(.v15),
    ],
    products: [
        .library(
            name: "NavigationKit",
            targets: ["NavigationKit"]
        ),
        .library(
            name: "NavigationKitMocks",
            targets: ["NavigationKitMocks"]
        ),
    ],
    targets: [
        .target(
            name: "NavigationKit",
            swiftSettings: [
                .enableUpcomingFeature("StrictConcurrency"),
            ]
        ),
        .target(
            name: "NavigationKitMocks",
            dependencies: ["NavigationKit"]
        ),
    ]
)
