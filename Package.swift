// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "itu-r-bs",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "ITU-R BS", targets: ["ITU-R BS"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/itu-r", branch: "main")
    ],
    targets: [
        .target(
            name: "ITU-R BS",
            dependencies: [
                .product(name: "ITU-R", package: "itu-r")
            ]
        ),
        .testTarget(
            name: "ITU-R BS Tests",
            dependencies: [.target(name: "ITU-R BS")]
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
