// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "w3c-soap",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "W3C SOAP", targets: ["W3C SOAP"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/w3c-publications", branch: "main"),
        .package(url: "https://github.com/rule-codes/xml", branch: "main"),
        .package(url: "https://github.com/rule-codes/product", branch: "main", traits: ["Macro"]),
    ],
    targets: [
        .target(
            name: "W3C SOAP",
            dependencies: [
                .product(name: "Product Macro", package: "product"),
                .product(name: "W3C", package: "w3c-publications"),
                .product(name: "XML", package: "xml"),
            ]
        ),
        .testTarget(
            name: "W3C SOAP Tests",
            dependencies: [
                .target(name: "W3C SOAP"),
                .product(name: "XML", package: "xml"),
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
