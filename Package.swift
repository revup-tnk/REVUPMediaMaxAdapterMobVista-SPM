// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "REVUPMediaMaxAdapterMobVista",
    platforms: [.iOS(.v15)],
    products: [
        .library(
            name: "REVUPMediaMaxAdapterMobVista",
            targets: ["REVUPMediaMaxAdapterMobVistaTarget"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package-Mintegral.git", exact: "801070001.0.0"),
    ],
    targets: [
        .target(
            name: "REVUPMediaMaxAdapterMobVistaTarget",
            dependencies: [
                .target(name: "REVUPMediaMaxAdapterMobVista"),
                .product(name: "AppLovinMediationMintegralAdapter", package: "AppLovin-MAX-Swift-Package-Mintegral"),
            ],
            path: "Sources"
        ),
        .binaryTarget(
            name: "REVUPMediaMaxAdapterMobVista",
            url: "https://github.com/revup-tnk/REVUP-iOS-SDK/releases/download/1.2.0/REVUPMediaMaxAdapterMobVista.zip",
            checksum: "cb2879c78145b1400bb7877516a1522c28838d863882e20bacd78c16f63feade"
        ),
    ]
)
