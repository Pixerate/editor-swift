// swift-tools-version: 6.0
// Generated: see README.md.
import PackageDescription

// Async code runs on its caller's executor, so editors, histories and tool registries, which are
// not Sendable, can be used from async tool handlers without hopping actors.
let settings: [SwiftSetting] = [.enableUpcomingFeature("NonisolatedNonsendingByDefault")]

let package = Package(
    name: "PixerateEditorSwift",
    platforms: [.macOS(.v14), .iOS(.v17)],
    products: [
        .library(name: "PixerateCore", targets: ["PixerateCore"]),
        .library(name: "PixerateCoreUI", targets: ["PixerateCoreUI"]),
        .library(name: "PixerateMarkdown", targets: ["PixerateMarkdown"]),
    ],
    targets: [
        .target(name: "PixerateCore", swiftSettings: settings),
        .target(name: "PixerateCoreUI", dependencies: ["PixerateCore"], swiftSettings: settings),
        .target(name: "PixerateMarkdown", swiftSettings: settings),
    ]
)
