#!/usr/bin/env bash
# android.sh <workdir> <out.aar>: libwebrtc.aar (classes.jar + arm64-v8a/armeabi-v7a .so).
set -euo pipefail
here=$(cd "$(dirname "$0")/.." && pwd)
work=$1 out=$2
export PATH="$work/depot_tools:$PATH" DEPOT_TOOLS_UPDATE=0
cd "$work/src"
# shellcheck disable=SC2046
python3 tools_webrtc/android/build_aar.py --build-dir "$work/src/out_aar" --output "$out" \
  --arch armeabi-v7a arm64-v8a --extra-gn-args $("$here/scripts/gn-args.sh")
unzip -l "$out"
