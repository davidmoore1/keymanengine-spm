// swift-tools-version: 6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let release = "v0.18.8"
let frameworks = ["DeviceKit": "df5ab73b8e159b958cfc1c69f024ef5987bf42807b85e001651caa64d82ac89e", "KeymanEngine": "317ad54ef2c3f00f4a0ef4d1dcb60639fea1570a9e72b498ecdf602267f83dda", "ReachabilitySIL": "e41763d1fd6822d881980aaf0bc1271b1609c6359e64c457460f56488a03ded4", "Sentry": "7a50524a8c86819725f1bd67039af1f8f63d4d12e635aa29aa9026dfeacb5536", "SentrySwiftUI": "6e224ff2492ce6afb48c18864fb498763c7f7466538c8ba8af4040d69f7ce3dc", "ZIPFoundation": "ce9484e06cf87ec14ce07c01d6218b7ea0ebe850257d0e7bddcdb9354f759d83"]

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
