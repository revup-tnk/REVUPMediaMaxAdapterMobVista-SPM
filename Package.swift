// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "REVUPMediaMaxAdapterMobVista",
    platforms: [.iOS(.v13)],
    products: [
        .library(
            name: "REVUPMediaMaxAdapterMobVista",
            targets: ["REVUPMediaMaxAdapterMobVistaTarget"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package.git", exact: "13.5.1"),
        .package(url: "https://github.com/Mintegral-official/MintegralAdSDK-Swift-Package.git", exact: "8.0.4"),
    ],
    targets: [
        .target(
            name: "REVUPMediaMaxAdapterMobVistaTarget",
            dependencies: [
                .target(name: "REVUPMediaMaxAdapterMobVista"),
                .target(name: "AppLovinMediationMintegralAdapter"),
                .product(name: "MintegralAdSDK", package: "MintegralAdSDK-Swift-Package"),
                .product(name: "AppLovinSDK", package: "AppLovin-MAX-Swift-Package"),
            ],
            path: "Sources"
        ),
        .binaryTarget(
            name: "REVUPMediaMaxAdapterMobVista",
            url: "https://github.com/revup-tnk/REVUP-iOS-SDK/releases/download/1.0.0/REVUPMediaMaxAdapterMobVista.zip",
            checksum: "b3a8880a9fc6dabe8743c11ec0bbab1a7aee61f4ba5e85e7ab379ef77d2a6445"
        ),
        .binaryTarget(
            name: "AppLovinMediationMintegralAdapter",
            url: "https://github.com/revup-tnk/REVUP-iOS-SDK/releases/download/1.0.0/AppLovinMediationMintegralAdapter.xcframework.zip",
            checksum: "ded2eb8b4478ee3016fceae7254bb7fc043f203d563f6e215cf8feaf803a37d3"
        ),
    ]
)
