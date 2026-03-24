// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "wuhu-fetch-async-http-client",
    products: [
        .library(
            name: "WuhuFetchAsyncHTTPClient",
            targets: ["WuhuFetchAsyncHTTPClient"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/wuhu-labs/wuhu-fetch", branch: "main"),
    ],
    targets: [
        .target(
            name: "WuhuFetchAsyncHTTPClient",
            dependencies: [
                .product(name: "WuhuFetch", package: "wuhu-fetch"),
            ]
        ),
        .testTarget(
            name: "WuhuFetchAsyncHTTPClientTests",
            dependencies: ["WuhuFetchAsyncHTTPClient"]
        ),
    ]
)
