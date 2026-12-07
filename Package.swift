// swift-tools-version: 6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let release = "v0.18.9"
let frameworks = ["DeviceKit": "02a1adf77386428f9614a61f400239a3a003e8d5c3a60d669805f8b42800441d", "KeymanEngine": "cab0a61de41236d01709bec8afa7795b06dd7c0f4fe9f08e92bd1a50ba750b93", "ReachabilitySIL": "5b0dd1a673dbca4fc96bd80331c6a9193acb53df06079faa976044c388d1a9fa", "Sentry": "ebf426725888c08d2ff04cfef3ddb8f56c92ee811a0512c51c17f9aba0eaf598", "SentrySwiftUI": "32fb93f684943b21406ac721375359c9c5df46a9848b70e4fea2120107ea916b", "ZIPFoundation": "3de05d06db26dc7afb9f670deefca530e1a86ee7a06c6a2c3f940d18f5c924c8"]

func xcframework(_ package: Dictionary<String, String>.Element) -> Target {
    let url = "https://github.com/davidmoore1/keymanengine-spm/releases/download/\(release)/\(package.key).xcframework.zip"
    return .binaryTarget(name: package.key, url: url, checksum: package.value)
}

let libOtherFrameworks = frameworks.filter({ $0.key != "KeymanEngine" })

let package = Package(
    name: "keymanengine-spm",
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "keymanengine-spm",
            type: .dynamic,
            targets: ["keymanengine-spm", "KeymanEngine"] + libOtherFrameworks.map { $0.key }),
    ] + frameworks.map { framework in
        .library(name: framework.key, targets: [framework.key])
    },
    dependencies: [],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "keymanengine-spm",
            dependencies: frameworks.map { .byName(name: $0.key) }),
        .testTarget(
            name: "keymanengine-spmTests",
            dependencies: ["keymanengine-spm"]
        ),
    ] + frameworks.map { xcframework($0) }
)
