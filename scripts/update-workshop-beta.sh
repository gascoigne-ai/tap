#!/usr/bin/env bash
# Write Formula/gascoigne-workshop-beta.rb for a released version, from that release's
# checksums.txt and wgpu-native.pin.
# usage: scripts/update-workshop-beta.sh 0.1.0-beta.1   (no leading v)
# For a dry run: SUMS_DIR reads those two files from a folder instead of the release,
# BASE_URL replaces where the archives are downloaded from, OUT where the formula goes.
set -euo pipefail

v=${1:?usage: update-workshop-beta.sh <version without v>}
repo=gascoigne-ai/gascoigne-workshop
base=${BASE_URL:-https://github.com/$repo/releases/download/v$v}
here=$(cd "$(dirname "$0")/.." && pwd)
out=${OUT:-$here/Formula/gascoigne-workshop-beta.rb}

fetch() { # file
  if [ -n "${SUMS_DIR:-}" ]; then cat "$SUMS_DIR/$1"; else curl -fsSL "$base/$1"; fi
}
sums=$(fetch checksums.txt)
pin=$(fetch wgpu-native.pin)

sha() { # platform
  local file=gascoigne-workshop-$v-$1.tar.gz sum
  sum=$(awk -v f="$file" '$2 == f { print $1 }' <<<"$sums")
  [ -n "$sum" ] || { echo "no checksum for $file" >&2; exit 1; }
  echo "$sum"
}

wgpu=$(awk '$1 == "version" { print $2 }' <<<"$pin")
[ -n "$wgpu" ] || { echo "no version in wgpu-native.pin" >&2; exit 1; }

library_sha() { # archive
  local sum
  sum=$(awk -v f="$1" '$1 == "sha256" && $2 == f { print $3 }' <<<"$pin")
  [ -n "$sum" ] || { echo "no checksum for $1 in wgpu-native.pin" >&2; exit 1; }
  echo "$sum"
}

# Assigned first, so a missing checksum stops the script before it writes anything.
mac=$(sha darwin-arm64)
linux_arm=$(sha linux-arm64)
linux_intel=$(sha linux-amd64)
library_mac=$(library_sha wgpu-macos-aarch64-release.zip)
library_arm=$(library_sha wgpu-linux-aarch64-release.zip)
library_intel=$(library_sha wgpu-linux-x86_64-release.zip)
library_base=https://github.com/gfx-rs/wgpu-native/releases/download/$wgpu

cat >"$out" <<EOF
class GascoigneWorkshopBeta < Formula
  desc "Desktop client for REST, WebSocket, SSE, MCP and gRPC calls (beta)"
  homepage "https://github.com/$repo"
  version "$v"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    # brew's style allows url and sha256 in an on_arm block, not directly in on_macos.
    on_arm do
      url "$base/gascoigne-workshop-$v-darwin-arm64.tar.gz"
      sha256 "$mac"

      resource "wgpu-native" do
        url "$library_base/wgpu-macos-aarch64-release.zip"
        sha256 "$library_mac"
      end
    end
  end

  on_linux do
    on_arm do
      url "$base/gascoigne-workshop-$v-linux-arm64.tar.gz"
      sha256 "$linux_arm"

      resource "wgpu-native" do
        url "$library_base/wgpu-linux-aarch64-release.zip"
        sha256 "$library_arm"
      end
    end
    on_intel do
      url "$base/gascoigne-workshop-$v-linux-amd64.tar.gz"
      sha256 "$linux_intel"

      resource "wgpu-native" do
        url "$library_base/wgpu-linux-x86_64-release.zip"
        sha256 "$library_intel"
      end
    end
  end

  def install
    if OS.mac?
      libexec.install "gascoigne-workshop"
    else
      libexec.install "usr/bin/gascoigne-workshop"
      share.install "usr/share/applications", "usr/share/icons"
    end

    library = shared_library("libwgpu_native")
    resource("wgpu-native").stage { (libexec/"lib").install "lib/#{library}" }
    # brew has fetched and checked the library, so the program must not download its own.
    (bin/"gascoigne-workshop").write_env_script opt_libexec/"gascoigne-workshop",
      UITOOLKIT_WGPU_LIB:         opt_libexec/"lib"/library,
      UITOOLKIT_WGPU_NO_DOWNLOAD: "1"
  end

  def caveats
    on_linux do
      <<~TEXT
        The window needs X11 (XWayland under Wayland) and a Vulkan driver from your system.
      TEXT
    end
  end

  test do
    system bin/"gascoigne-workshop", "-icon-png", testpath/"icon.png"
    assert_path_exists testpath/"icon.png"
  end
end
EOF
echo "$out -> $v"
