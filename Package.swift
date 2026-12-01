// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapacitorFacebookTracking",
    platforms: [.iOS(.v15)],
    products: [.library(name: "CapacitorFacebookTracking", targets: ["CapacitorFacebookTracking"])],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor-swift-pm.git", from: "8.0.0"),
        .package(url: "https://github.com/facebook/facebook-ios-sdk.git", from: "18.0.0")
    ],
    targets: [
        .target(
            name: "CapacitorFacebookTracking",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor-swift-pm"),
                .product(name: "FacebookCore", package: "facebook-ios-sdk"),
                .product(name: "FacebookLogin", package: "facebook-ios-sdk")
            ],
            path: "ios/Plugin",
            exclude: ["Plugin.h", "Info.plist"]
        )
    ]
)
