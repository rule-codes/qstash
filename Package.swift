// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "qstash",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "QStash", targets: ["QStash"]),
        .library(name: "QStash Test Support", targets: ["QStash Test Support"]),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/interface", branch: "main"),
        .package(url: "https://github.com/rule-codes/http-router", branch: "main", traits: ["Interface", "JSON"]),
        .package(url: "https://github.com/rule-codes/json", branch: "main"),
        .package(url: "https://github.com/rule-codes/coder", branch: "main", traits: ["Macros", "Syntax"]),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-7519", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-2104", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-4648", branch: "main"),
        .package(url: "https://github.com/rule-codes/nist-fips-180-4", branch: "main"),
        .package(url: "https://github.com/rule-codes/ascii", branch: "main"),
    ],
    targets: [
        .target(
            name: "QStash",
            dependencies: [
                .product(name: "Interface", package: "interface"),
                .product(name: "HTTP", package: "http-router"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Byte", package: "byte"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "IETF RFC 7519", package: "ietf-rfc-7519"),
                .product(name: "IETF RFC 2104", package: "ietf-rfc-2104"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "FIPS 180-4", package: "nist-fips-180-4"),
                .product(name: "FIPS 180-4 Digest", package: "nist-fips-180-4"),
                .product(name: "ASCII", package: "ascii"),
            ]
        ),
        .target(
            name: "QStash Test Support",
            dependencies: [
                .target(name: "QStash"),
                .product(name: "Interface", package: "interface"),
                .product(name: "HTTP", package: "http-router"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
            ]
        ),
        .testTarget(
            name: "QStash Tests",
            dependencies: [
                .target(name: "QStash"),
                .target(name: "QStash Test Support"),
                .product(name: "Interface", package: "interface"),
                .product(name: "HTTP", package: "http-router"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "JSON", package: "json"),
                .product(name: "Byte", package: "byte"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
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
