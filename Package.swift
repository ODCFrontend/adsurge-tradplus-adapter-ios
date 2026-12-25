// swift-tools-version: 5.9
import PackageDescription

let package = Package(
  name: "AdSurgeADNAdapterForTradPlus",
  platforms: [
    .iOS(.v12)
  ],
  products: [
    .library(
      name: "AdSurgeADNAdapterForTradPlus",
      targets: ["AdSurgeADNAdapterForTradPlusTarget"]
    )
  ],
  dependencies: [
    .package(url: "https://github.com/ODCFrontend/adsurge-adn-ios.git", exact: "2.1.0"),
    .package(url: "https://github.com/tradplus/TradPlusAdSDK-SPM.git", "13.7.0"..<"99.0.0"),
  ],
  targets: [
    .target(
      name: "AdSurgeADNAdapterForTradPlusTarget",
      dependencies: [
        .target(name: "AdSurgeADNAdapterForTradPlus"),
        .product(name: "AdSurgeSDK", package: "adsurge-adn-ios"),
        .product(name: "TradPlusAdSDK", package: "TradPlusAdSDK-SPM"),
      ],
      path: "AdSurgeADNAdapterForTradPlusTarget"
    ),
    .binaryTarget(
      name: "AdSurgeADNAdapterForTradPlus",
      url:
        "https://github.com/ODCFrontend/adsurge-tradplus-adapter-ios/releases/download/2.1.0/AdSurgeADNAdapterForTradPlus.zip",
      checksum: "df3740687398612edf4558ace5cdb85188ca0b311891862aed1debe76e0b2f95"
    ),
  ]
)
