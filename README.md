# PVLibraryServices

Shared SwiftPM products from [Provenance](https://github.com/Provenance-Emu/Provenance/tree/fb931450cfd9c2b7a3085747aee775a2d4636812). Source and tests retain the original module names. See LICENSE.md and individual file notices.

PVLibrarySharing connects to remote game libraries. PVWebServerHost provides the local server adapter. Each product has its own dependencies and tests. PVWebServerHost also supports explicit static and dynamic linking.

Select only the products needed by your target, for example

    .product(name: "PVLibrarySharing", package: "PVLibraryServices")

This is a source package. Run swift test on macOS or use the package workflow for simulator builds.
