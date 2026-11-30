// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "agora_chat_callkit",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "agora-chat-callkit",
            targets: ["agora_chat_callkit"]
        )
    ],
    dependencies: [
        .package(
            name: "FlutterFramework",
            path: "../FlutterFramework"
        )
    ],
    targets: [
        .target(
            name: "agora_chat_callkit",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework")
            ],
            path: "Sources/agora_chat_callkit",
            publicHeadersPath: "include",
            cSettings: [
                .headerSearchPath("include/agora_chat_callkit")
            ]
        )
    ]
)
