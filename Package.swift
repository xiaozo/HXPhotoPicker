// swift-tools-version:5.3
import PackageDescription

let package = Package(
    name: "HXPhotoPicker",
    platforms: [.iOS(.v14)],
    products: [
        .library(
            name: "HXPhotoPicker",
            targets: ["HXPhotoPicker"]),
    ],
    dependencies: [
        // 添加 Kingfisher 依赖
        .package(url: "https://github.com/onevcat/Kingfisher.git", from: "7.0.0")
    ],
    targets: [
        .target(
            name: "HXPhotoPicker",
            dependencies: [
                // 将 Kingfisher 添加到 target 依赖
                .product(name: "Kingfisher", package: "Kingfisher")
            ],
            path: "Sources",
            resources: [
                .process("HXPhotoPicker/Resources/HXPhotoPicker.bundle"),
                .copy("HXPhotoPicker/Resources/PrivacyInfo.xcprivacy")
            ],
            swiftSettings: [
                .define("HXPICKER_ENABLE_SPM"),
                .define("HXPICKER_ENABLE_PICKER"),
                .define("HXPICKER_ENABLE_EDITOR"),
                .define("HXPICKER_ENABLE_CAMERA"),
                .define("HXPICKER_ENABLE_CORE_IMAGEVIEW_KF"),
                .define("HXPICKER_ENABLE_CORE"),
            ]),
    ]
)
