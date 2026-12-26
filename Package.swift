// swift-tools-version: 6.0
import PackageDescription

// Three targets so the domain can be tested. An executable target cannot be imported, so
// everything worth a test — the CLIProxyAPI parser and the usage maths — lives in
// `ClaudexCore`; the executable keeps the views, the menu bar item and the argument parsing.
let package = Package(
    name: "claudex",
    platforms: [.macOS(.v14)],
    targets: [
        .target(
            name: "ClaudexCore",
            path: "Sources/ClaudexCore"
        ),
        .executableTarget(
            name: "claudex",
            dependencies: ["ClaudexCore"],
            path: "Sources/claudex",
            exclude: [
                "App/UsagePopover.prototype.html",
            ]
        ),
        .testTarget(
            name: "ClaudexCoreTests",
            dependencies: ["ClaudexCore"],
            path: "Tests/ClaudexCoreTests"
        ),
    ]
)
