// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "vocos-swift",
    platforms: [.macOS(.v14), .iOS(.v16)],
    products: [
        .library(
            name: "Vocos",
            targets: ["Vocos"]),
    ],
    dependencies: [
        .package(url: "https://github.com/valfrom/mlx-swift.git", revision: "1257e7fd89cf4357a4cea7558ffe97c3001f13de"),
        .package(url: "https://github.com/huggingface/swift-transformers", from: "1.0.0"),
    ],
    targets: [
        .target(
            name: "Vocos",
            dependencies: [
                .product(name: "MLX", package: "mlx-swift"),
                .product(name: "MLXNN", package: "mlx-swift"),
                .product(name: "MLXFFT", package: "mlx-swift"),
                .product(name: "MLXRandom", package: "mlx-swift"),
                .product(name: "Transformers", package: "swift-transformers"),
            ],
            path: "Sources/Vocos"),
    ]
)
