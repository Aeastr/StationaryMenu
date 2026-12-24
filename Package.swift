// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "StationaryMenu",
    platforms: [.iOS(.v16), .macOS(.v13), .tvOS(.v16), .watchOS(.v9), .visionOS(.v1)],
    products: [.library(name: "StationaryMenu", targets: ["StationaryMenu"])],
    targets: [.target(name: "StationaryMenu")]
)
