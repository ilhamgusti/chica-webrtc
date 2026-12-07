// swift-tools-version:5.9
// Written by the release job: libwebrtc M158, audio-focused GN args (see gn-args.txt).
import PackageDescription

let package = Package(
    name: "WebRTC",
    platforms: [.iOS(.v14)],
    products: [.library(name: "WebRTC", targets: ["WebRTC"])],
    targets: [
        .binaryTarget(name: "WebRTC", url: "https://github.com/ilhamgusti/chica-webrtc/releases/download/158.0.1/WebRTC.xcframework.zip", checksum: "ce42f733b73a9c70c87957638542b0e10d46dd36741fec21df06445560818821"),
    ]
)
