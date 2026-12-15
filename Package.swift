// swift-tools-version: 6.2
import PackageDescription

// BEGIN BINARIES (written by the shared-actions manifest writer; empty on main, filled at release tags)
#if os(macOS)
let binaries: [Target] = [
    .binaryTarget(name: "swift-bundler_Apple", url: "https://github.com/fireblade-engine/swift-bundler/releases/download/3.1.1/swift-bundler_Apple.artifactbundle.zip", checksum: "ce372e534809eaeebbc06116ab9c7f95df62cb2cd1214b9a5af1db9a7e01ae55"),
]
#elseif os(Linux)
let binaries: [Target] = [
    .binaryTarget(name: "swift-bundler_Linux", url: "https://github.com/fireblade-engine/swift-bundler/releases/download/3.1.1/swift-bundler_Linux.artifactbundle.zip", checksum: "6d85b3db60900dbdba03ad2eac467e1d8a5fd73cf550d348cef21a9655979a42"),
]
#elseif os(Windows)
let binaries: [Target] = [
    .binaryTarget(name: "swift-bundler_Windows", url: "https://github.com/fireblade-engine/swift-bundler/releases/download/3.1.1/swift-bundler_Windows.artifactbundle.zip", checksum: "323c69dc0a8649cb3cd436aec4e875de388df95770987cdfb9f9bca24dcfe2fd"),
]
#else
let binaries: [Target] = []
#endif
// END BINARIES

// A tool repo has no products or targets of its own; the release only needs the binaries block.
let package = Package(name: "swift-bundler", targets: binaries)
