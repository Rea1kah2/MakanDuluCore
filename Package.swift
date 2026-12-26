// swift-tools-version: 5.7

import PackageDescription

let package = Package(
    name: "MakanDuluCore",
    platforms: [
        .iOS(.v16),
        .macOS(.v12)
    ],
    products: [
        .library(
            name: "MakanDuluCore",
            targets: ["MakanDuluCore"]
        )
    ],
    dependencies: [],
    targets: [
        .target(
            name: "MakanDuluCore",
            dependencies: []
        ),
        .testTarget(
            name: "MakanDuluCoreTests",
            dependencies: ["MakanDuluCore"]
        )
    ]
)
