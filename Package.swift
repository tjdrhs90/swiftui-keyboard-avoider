// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "KeyboardAvoider",
    platforms: [
        .iOS(.v14)
    ],
    products: [
        .library(
            name: "KeyboardAvoider",
            targets: ["KeyboardAvoider"]
        ),
    ],
    targets: [
        .target(
            name: "KeyboardAvoider",
            path: "Sources/KeyboardAvoider"
        ),
    ]
)
