// swift-tools-version: 5.9
// This file is part of divine_camera and is covered by the Mozilla Public
// License, v. 2.0 (see the LICENSE file at the repository root).

import PackageDescription

let package = Package(
  name: "divine_camera",
  platforms: [
    .macOS("10.14")
  ],
  products: [
    .library(name: "divine-camera", targets: ["divine_camera"])
  ],
  dependencies: [],
  targets: [
    .target(
      name: "divine_camera",
      path: "Sources/divine_camera",
      resources: [
        .process("Resources")
      ]
    )
  ]
)
