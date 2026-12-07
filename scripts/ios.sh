#!/usr/bin/env bash
# ios.sh <workdir> <out.zip>: WebRTC.xcframework (device arm64, simulator arm64), zipped for SwiftPM.
set -euo pipefail
here=$(cd "$(dirname "$0")/.." && pwd)
work=$1 out=$2
export PATH="$work/depot_tools:$PATH" DEPOT_TOOLS_UPDATE=0
cd "$work/src"
# shellcheck disable=SC2046
python3 tools_webrtc/ios/build_ios_libs.py --output-dir "$work/src/out_ios" \
  --arch device:arm64 simulator:arm64 --deployment-target 14.0 --extra-gn-args $("$here/scripts/gn-args.sh")
cd "$work/src/out_ios"
rm -f "$out"
ditto -c -k --sequesterRsrc --keepParent WebRTC.xcframework "$out"
du -sh WebRTC.xcframework/*/WebRTC.framework/WebRTC "$out"
