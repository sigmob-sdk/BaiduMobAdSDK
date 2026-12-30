// swift-tools-version: 5.7
import PackageDescription

let package = Package(
    name: "BaiduMobAdSDK",
    platforms: [.iOS(.v12)],
    products: [.library(name: "BaiduMobAdSDK", targets: ["BaiduMobAdSDKSupport"])],
    targets: [
        .binaryTarget(name: "BaiduMobAdSDK", path: "BaiduMobAdSDK.xcframework"),
        .target(
            name: "BaiduMobAdSDKSupport",
            dependencies: ["BaiduMobAdSDK"],
            resources: [.copy("Resources/baidumobadsdk.bundle")],
            linkerSettings: [
                .linkedFramework("CoreLocation", .when(platforms: [.iOS])),
                .linkedFramework("SystemConfiguration", .when(platforms: [.iOS])),
                .linkedFramework("CoreGraphics", .when(platforms: [.iOS])),
                .linkedFramework("CoreMotion", .when(platforms: [.iOS])),
                .linkedFramework("CoreTelephony", .when(platforms: [.iOS])),
                .linkedFramework("AdSupport", .when(platforms: [.iOS])),
                .linkedFramework("QuartzCore", .when(platforms: [.iOS])),
                .linkedFramework("WebKit", .when(platforms: [.iOS])),
                .linkedFramework("MessageUI", .when(platforms: [.iOS])),
                .linkedFramework("SafariServices", .when(platforms: [.iOS])),
                .linkedFramework("AVFoundation", .when(platforms: [.iOS])),
                .linkedFramework("EventKit", .when(platforms: [.iOS])),
                .linkedFramework("CoreMedia", .when(platforms: [.iOS])),
                .linkedFramework("StoreKit", .when(platforms: [.iOS])),
                .linkedLibrary("c++", .when(platforms: [.iOS]))
            ]
        )
    ]
)
