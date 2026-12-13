#!/usr/bin/env bash
# Write Casks/gascoigne-workshop-beta.rb for a released version, from that release's checksums.txt.
# usage: scripts/update-workshop-beta-cask.sh 0.1.0-beta.3   (no leading v)
# Dry run: SUMS_DIR reads checksums.txt from a folder, OUT is where the cask goes.
set -euo pipefail

v=${1:?usage: update-workshop-beta-cask.sh <version without v>}
repo=gascoigne-ai/gascoigne-workshop
base=https://github.com/$repo/releases/download/v$v
here=$(cd "$(dirname "$0")/.." && pwd)
out=${OUT:-$here/Casks/gascoigne-workshop-beta.rb}

if [ -n "${SUMS_DIR:-}" ]; then sums=$(cat "$SUMS_DIR/checksums.txt"); else sums=$(curl -fsSL "$base/checksums.txt"); fi

file=gascoigne-workshop-$v-darwin-arm64-app.zip
sum=$(awk -v f="$file" '$2 == f { print $1 }' <<<"$sums")
[ -n "$sum" ] || { echo "no checksum for $file" >&2; exit 1; }

mkdir -p "$(dirname "$out")"
cat >"$out" <<EOF
cask "gascoigne-workshop-beta" do
  arch arm: "arm64"

  version "$v"
  sha256 "$sum"

  url "https://github.com/$repo/releases/download/v#{version}/gascoigne-workshop-#{version}-darwin-#{arch}-app.zip"
  name "Gascoigne Workshop"
  desc "Desktop client for REST, WebSocket, SSE, MCP and gRPC calls (beta)"
  homepage "https://github.com/$repo"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura" # TODO: set to the real minimum

  app "Gascoigne Workshop.app"
  binary "#{appdir}/Gascoigne Workshop.app/Contents/MacOS/gascoigne-workshop"

  zap trash: "~/Library/Application Support/gascoigne-workshop"
end
EOF
echo "$out -> $v"
