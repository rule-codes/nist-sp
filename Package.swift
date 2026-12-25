// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "nist-sp",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "NIST SP", targets: ["NIST SP"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/nist-publications", branch: "main")
    ],
    targets: [
        .target(
            name: "NIST SP",
            dependencies: [
                .product(name: "NIST", package: "nist-publications")
            ]
        ),
        .testTarget(
            name: "NIST SP Tests",
            dependencies: [.target(name: "NIST SP")]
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
