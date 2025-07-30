// swift-tools-version: 5.7
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
  name: "BezierSwift",
  platforms: [
    .iOS(.v15),
  ],
  products: [
    .library(
      name: "BezierSwift",
      targets: ["BezierSwift"]),
  ],
  dependencies: [],
  targets: [
    .target(
      name: "BezierSwift",
      dependencies: [],
      path: "Sources",
      resources: [.process("Resources")]
    ),
    .testTarget(
      name: "BezierSwiftTests",
      dependencies: ["BezierSwift"]),
  ],
  swiftLanguageVersions: [.v5]
)
