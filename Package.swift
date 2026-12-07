// swift-tools-version: 6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let release = "v0.18.8"
let frameworks = ["DeviceKit": "06fae7d01a22ca0b907783d6ec3a4c82228a3fa8c10786f5ad5e84234f5e4c12", "KeymanEngine": "170a5b2816082778157c3daa5b81eb56156cb7e2a14d194ba7aab3dde6fee27c", "ReachabilitySIL": "cce8a7e36a2c72e73d86608c9838358a864a21fa73a15ff7344d4f8e1a7beb84", "Sentry": "abf9ac24c091c5f5e55f5435c56a8c14712fca65948f5334a9d815118a41a47e", "SentrySwiftUI": "0db5dc80b7e995130d53a2441937cdc7635ac76b8ac57da3d896d98e61684628", "ZIPFoundation": "2a242cab3d240781425c74fe58d56f48e47eb846dcd49166aed2f05db46a9b8e"]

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
