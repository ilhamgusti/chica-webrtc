# chica-webrtc

libwebrtc builds for Chica's Nobar voice chat (audio only), made on GitHub Actions.

- Source: WebRTC at `branch-heads/$WEBRTC_BRANCH` (Chromium milestone `$MILESTONE`), set in `config.env`.
- Size cut by GN args only (`gn-args.txt`), with no source patches: VP9, AV1 (libaom, dav1d where optional), SCTP data channels, protobuf and trace events are left out. VP8 stays, because WebRTC links it unconditionally.
- Android: `libwebrtc-audio-<tag>.aar` (classes.jar + `arm64-v8a`, `armeabi-v7a`), via `tools_webrtc/android/build_aar.py`.
- iOS: `WebRTC.xcframework.zip` (device arm64, simulator arm64), via `tools_webrtc/ios/build_ios_libs.py`, served to SwiftPM by this repo's `Package.swift`.

## Release

Bump `REV` (or `MILESTONE` + `WEBRTC_BRANCH`) in `config.env`, push, then run the **build** workflow. The release job writes `Package.swift` (URL + checksum), tags `MILESTONE.0.REV` and publishes both files.

Use from SwiftPM: `.package(url: "https://github.com/ilhamgusti/chica-webrtc", exact: "158.0.1")`, product `WebRTC`.
