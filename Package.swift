// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "PVLibraryServices",
    defaultLocalization: "en",
    platforms: [
        .iOS(.v17), .tvOS(.v17), .macOS(.v14), .macCatalyst(.v17),
        .watchOS(.v9), .visionOS(.v1)
    ],
    products: [
        .library(
            name: "PVLibrarySharing",
            targets: ["PVLibrarySharing"]
        ),
        .library(
            name: "PVWebServerHost",
            targets: ["PVWebServerHost"]
        ),
        .library(
            name: "PVWebServerHost-Dynamic",
            type: .dynamic,
            targets: ["PVWebServerHost"]
        ),
        .library(
            name: "PVWebServerHost-Static",
            type: .static,
            targets: ["PVWebServerHost"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/Provenance-Emu/PVSystems.git", from: "1.0.5"),
        .package(url: "https://github.com/Provenance-Emu/PVLogging.git", .upToNextMinor(from: "1.0.1")),
        .package(url: "https://github.com/Provenance-Emu/emulator-content-server.git", .upToNextMinor(from: "0.1.15")),
        .package(url: "https://github.com/Provenance-Emu/PVRemoteLibrary.git", .upToNextMinor(from: "0.3.6")),
        .package(url: "https://github.com/Provenance-Emu/ContinuityKit.git", exact: "2.0.3"),
        .package(url: "https://github.com/Provenance-Emu/PVWebServer.git", from: "1.3.6")
    ],
    targets: [
        .target(
            name: "PVLibrarySharing",
            dependencies: [
                .product(name: "PVSystems", package: "PVSystems"),
                "PVLogging",
                .product(name: "EmulatorContentClient", package: "emulator-content-server"),
                .product(name: "RomMClient", package: "emulator-content-server"),
                .product(name: "PVRemoteLibrary", package: "PVRemoteLibrary"),
                .product(name: "ContinuityKit", package: "ContinuityKit")
            ]
        ),

        // MARK: SwiftPM tests
        .testTarget(
            name: "PVLibrarySharingTests",
            dependencies: [
                "PVLibrarySharing",
                .product(name: "RomMClient", package: "emulator-content-server"),
                .product(name: "PVSystems", package: "PVSystems"),
                .product(name: "PVRemoteLibrary", package: "PVRemoteLibrary"),
                .product(name: "ContinuityKit", package: "ContinuityKit")
            ]
        ),
        .target(
            name: "PVWebServerHost",
            dependencies: [
                "PVLogging",
                .product(name: "PVWebServer", package: "PVWebServer")
            ],
            swiftSettings: [.swiftLanguageMode(.v5)]
        ),

        // MARK: SwiftPM tests
        .testTarget(
            name: "PVWebServerHostTests",
            dependencies: ["PVWebServerHost"],
            swiftSettings: [.swiftLanguageMode(.v5)]
        )
    ],
    swiftLanguageModes: [.v5, .v6]
)
