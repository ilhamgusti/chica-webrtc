#!/usr/bin/env bash
# fetch.sh <android|ios> <workdir>: depot_tools + WebRTC at branch-heads/$WEBRTC_BRANCH, shallow.
set -euo pipefail
here=$(cd "$(dirname "$0")/.." && pwd)
. "$here/config.env"
os=$1 work=$2
mkdir -p "$work" && cd "$work"
[ -d depot_tools ] || git clone --depth 1 https://chromium.googlesource.com/chromium/tools/depot_tools.git
export PATH="$work/depot_tools:$PATH" DEPOT_TOOLS_UPDATE=0
cat > .gclient <<GC
solutions = [{ "name": "src", "url": "https://webrtc.googlesource.com/src.git", "deps_file": "DEPS", "managed": False, "custom_deps": {} }]
target_os = ["$os"]
GC
gclient sync --nohooks --no-history --shallow -r "src@refs/branch-heads/$WEBRTC_BRANCH" -j 8
gclient runhooks
git -C src log -1 --format='%H %cd'
