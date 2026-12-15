// swift-tools-version: 6.2
import PackageDescription

// BEGIN BINARIES (written by the shared-actions manifest writer; empty on main, filled at release tags)
#if os(macOS)
let binaries: [Target] = [
    .binaryTarget(name: "swift-bundler_Apple", url: "https://github.com/fireblade-engine/swift-bundler/releases/download/3.1.0/swift-bundler_Apple.artifactbundle.zip", checksum: "998f97ea7c567710047d88478e01275141fad224fc28864805ad063a4b5630a6"),
]
#elseif os(Linux)
let binaries: [Target] = [
    .binaryTarget(name: "swift-bundler_Linux", url: "https://github.com/fireblade-engine/swift-bundler/releases/download/3.1.0/swift-bundler_Linux.artifactbundle.zip", checksum: "a69934a9a9fe2796f86975cceb2c6efeb8b5e5d5d32b85a4b30cf8323a2d4098"),
]
#elseif os(Windows)
let binaries: [Target] = [
    .binaryTarget(name: "swift-bundler_Windows", url: "https://github.com/fireblade-engine/swift-bundler/releases/download/3.1.0/swift-bundler_Windows.artifactbundle.zip", checksum: "9ac63e75f45c1f61257ac7b547201c86864354383e6c4ec68d80c57f665376f5"),
]
#else
let binaries: [Target] = []
#endif
// END BINARIES

// A tool repo has no products or targets of its own; the release only needs the binaries block.
let package = Package(name: "swift-bundler", targets: binaries)
