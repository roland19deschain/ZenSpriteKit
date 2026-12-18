// swift-tools-version: 6.4

import PackageDescription

let package = Package(
	name: "ZenSpriteKit",
	platforms: [
		.iOS(.v26),
		.tvOS(.v26),
		.macOS(.v26),
		.watchOS(.v26)
	],
	products: [
		.library(
			name: "ZenSpriteKit",
			type: .static,
			targets: ["ZenSpriteKit"]
		)
	],
	dependencies: [
		.package(url: "https://github.com/roland19deschain/ZenSwift.git", from: "3.0.0")
	],
	targets: [
		.target(
			name: "ZenSpriteKit",
			dependencies: [
				.product(name: "ZenSwift", package: "zenswift")
			],
			path: "Sources/"
		),
		.testTarget(
			name: "ZenSpriteKitTests",
			dependencies: ["ZenSpriteKit"],
			path: "Tests/"
		)
	],
	swiftLanguageModes: [.v6]
)
