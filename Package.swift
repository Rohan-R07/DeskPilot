// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "DeskPilot",
    platforms: [
        .iOS(.v17),
        .macOS(.v14),
    ],
    products: [
        // An xtool project should contain exactly one library product,
        // representing the main app.
        .library(
            name: "DeskPilot",
            targets: ["DeskPilot"]
        ),
    ],
    targets: [
        .target(
            name: "DeskPilot"
        ),
    ]
)
