// swift-tools-version: 5.10
import PackageDescription

// a library that exports nothing can not be a dll, so windows links it into whatever uses it
#if os(Windows)
  let libraryType: Product.Library.LibraryType? = nil
#else
  let libraryType: Product.Library.LibraryType? = .dynamic
#endif

let package = Package(
  name: "MetaZStandard",
  platforms: [
    .macOS(.v14),
    .visionOS(.v1),
    .iOS(.v17),
    .tvOS(.v17),
    .watchOS(.v10),
  ],
  products: [
    .library(
      name: "ZStandard",
      type: libraryType,
      targets: ["ZStandard"]
    ),
  ],
  targets: [
    .target(
      name: "ZStandard",
      publicHeadersPath: "."
    ),
  ],
  cLanguageStandard: .gnu17,
  cxxLanguageStandard: .cxx17
)
