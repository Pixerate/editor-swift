# Pixerate editor modules for Swift

Swift modules shared by Pixerate's apps, for macOS 14 and iOS 17 or later.

| Module | What it holds |
| :--- | :--- |
| `PixerateMarkdown` | A CommonMark and GFM engine: parser, HTML renderer, HTML to Markdown converter, code highlighter, and formatting and editing commands. Foundation only. |
| `PixerateCore` | Editor documents, history, commands, agent tools and a loopback MCP server. |
| `PixerateCoreUI` | SwiftUI settings for the MCP server. |
| `PixerateChart` | The chart editor without its views: chart specs, scales, statistics, layout, SVG and agent tools. Foundation only. |
| `PixerateChartUI` | SwiftUI chart views and the chart editor. |

```swift
.package(url: "https://github.com/Pixerate/editor-swift", .upToNextMinor(from: "0.154.1"))
// target dependency:
.product(name: "PixerateMarkdown", package: "editor-swift")
```

`swift test` runs the Markdown engine against the CommonMark and GFM examples and the shared editing
corpus in `packages/markdown-conformance`.

This repository is generated from Pixerate's private editor repository on each release, so changes
made here are overwritten. Issues are welcome; numbers such as `#546` in comments refer to the
private repository.

MIT licensed. Third-party notices are in [THIRD_PARTY_NOTICES.md](./THIRD_PARTY_NOTICES.md). The
CommonMark and GFM examples the tests use are CC BY-SA 4.0: see
[their readme](./packages/swift/Tests/PixerateMarkdownTests/Fixtures/README.md).
