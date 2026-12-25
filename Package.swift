// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "iana-media-types",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "IANA Media Types", targets: ["IANA Media Types"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/iana-publications", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-6838", branch: "main"),
    ],
    targets: [
        .target(
            name: "IANA Media Types",
            dependencies: [
                .product(name: "IANA", package: "iana-publications"),
                .product(name: "IETF RFC 6838", package: "ietf-rfc-6838"),
            ]
        ),
        .testTarget(
            name: "IANA Media Types Tests",
            dependencies: [
                .target(name: "IANA Media Types")
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
