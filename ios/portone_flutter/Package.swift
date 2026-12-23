// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "portone_flutter",
    platforms: [.iOS(.v13)],
    products: [
        .library(name: "portone-flutter", targets: ["portone_flutter"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        .target(
            name: "portone_flutter",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework")
            ]
        )
    ]
)
