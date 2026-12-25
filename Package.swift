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
        .library(name: "PixerateChart", targets: ["PixerateChart"]),
        .library(name: "PixerateChartUI", targets: ["PixerateChartUI"]),
        .library(name: "PixerateCore", targets: ["PixerateCore"]),
        .library(name: "PixerateCoreUI", targets: ["PixerateCoreUI"]),
        .library(name: "PixerateMarkdown", targets: ["PixerateMarkdown"]),
    ],
    targets: [
        .target(name: "PixerateChart", dependencies: ["PixerateContracts", "PixerateCore", "PixerateRaster"], path: "packages/swift/Sources/PixerateChart", swiftSettings: settings),
        .target(name: "PixerateChartUI", dependencies: ["PixerateChart", "PixerateCore", "PixerateRaster"], path: "packages/swift/Sources/PixerateChartUI", swiftSettings: settings),
        .target(name: "PixerateCore", path: "packages/swift/Sources/PixerateCore", swiftSettings: settings),
        .target(name: "PixerateCoreUI", dependencies: ["PixerateCore"], path: "packages/swift/Sources/PixerateCoreUI", swiftSettings: settings),
        .target(name: "PixerateMarkdown", path: "packages/swift/Sources/PixerateMarkdown", swiftSettings: settings),
        .target(name: "PixerateContracts", path: "packages/conformance", sources: ["swift"], resources: [.copy("domains")], swiftSettings: settings),
        .target(name: "PixerateRaster", dependencies: ["PixerateCore"], path: "packages/swift/Sources/PixerateRaster", swiftSettings: settings),
        .testTarget(
            name: "PixerateMarkdownTests",
            dependencies: ["PixerateMarkdown"],
            path: "packages/swift/Tests/PixerateMarkdownTests",
            resources: [.copy("Fixtures")],
            swiftSettings: settings
        ),
    ]
)
