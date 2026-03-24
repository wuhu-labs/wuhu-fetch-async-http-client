// swift-tools-version: 6.2

import PackageDescription

let package = Package(
  name: "wuhu-fetch-async-http-client",
  platforms: [
    .iOS(.v13),
    .macOS(.v10_15),
    .tvOS(.v13),
    .watchOS(.v6),
  ],
  products: [
    .library(
      name: "FetchAsyncHTTPClient",
      targets: ["FetchAsyncHTTPClient"]
    ),
  ],
  dependencies: [
    .package(url: "https://github.com/wuhu-labs/wuhu-fetch", branch: "main"),
    .package(url: "https://github.com/swift-server/async-http-client.git", from: "1.32.1"),
    .package(url: "https://github.com/apple/swift-nio.git", from: "2.81.0"),
    .package(url: "https://github.com/apple/swift-configuration.git", exact: "1.1.0"),
  ],
  targets: [
    .target(
      name: "FetchAsyncHTTPClient",
      dependencies: [
        .product(name: "AsyncHTTPClient", package: "async-http-client"),
        .product(name: "Fetch", package: "wuhu-fetch"),
        .product(name: "NIOCore", package: "swift-nio"),
        .product(name: "NIOHTTP1", package: "swift-nio"),
      ]
    ),
    .testTarget(
      name: "FetchAsyncHTTPClientTests",
      dependencies: [
        "FetchAsyncHTTPClient",
        .product(name: "AsyncHTTPClient", package: "async-http-client"),
        .product(name: "Fetch", package: "wuhu-fetch"),
        .product(name: "FetchTesting", package: "wuhu-fetch"),
      ]
    ),
  ]
)
