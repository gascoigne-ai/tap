#!/usr/bin/env bash
# Write Casks/gascoigne-workshop-beta.rb for a released version, from that release's checksums.txt.
# usage: scripts/update-workshop-beta-cask.sh 0.1.0-beta.3   (no leading v)
# For a dry run: SUMS_DIR reads checksums.txt from a folder instead of the release,
# BASE_URL replaces where the app archive is downloaded from, OUT where the cask goes.
set -euo pipefail

v=${1:?usage: update-workshop-beta-cask.sh <version without v>}
repo=gascoigne-ai/gascoigne-workshop
here=$(cd "$(dirname "$0")/.." && pwd)
out=${OUT:-$here/Casks/gascoigne-workshop-beta.rb}

if [ -n "${SUMS_DIR:-}" ]; then
  sums=$(cat "$SUMS_DIR/checksums.txt")
else
  sums=$(curl -fsSL "https://github.com/$repo/releases/download/v$v/checksums.txt")
fi

file=gascoigne-workshop-$v-macos-arm64.zip
sum=$(awk -v f="$file" '$2 == f { print $1 }' <<<"$sums")
[ -n "$sum" ] || { echo "no checksum for $file" >&2; exit 1; }

# A dry run names the archive by its folder; a release lets brew fill in the version.
if [ -n "${BASE_URL:-}" ]; then
  url="$BASE_URL/$file"
else
  url="https://github.com/$repo/releases/download/v#{version}/gascoigne-workshop-#{version}-macos-arm64.zip"
fi

# Written beside the target first, so a failure leaves the old cask alone.
mkdir -p "$(dirname "$out")"
tmp=$(mktemp "$out.XXXXXX")
trap 'rm -f "$tmp"' EXIT
cat >"$tmp" <<EOF
cask "gascoigne-workshop-beta" do
  version "$v"
  sha256 "$sum"

  url "$url"
  name "Gascoigne Workshop"
  desc "Desktop client for REST, WebSocket, SSE, MCP and gRPC calls (beta)"
  homepage "https://github.com/$repo"

  depends_on arch: :arm64
  depends_on macos: ">= :big_sur"

  app "Gascoigne Workshop.app"
  binary "#{appdir}/Gascoigne Workshop.app/Contents/MacOS/gascoigne-workshop"

  # The app is signed ad hoc (no Apple developer account), so Gatekeeper would refuse
  # the quarantined download. Installing from this tap is the user's decision to trust it.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Gascoigne Workshop.app"]
  end

  zap trash: "~/Library/Application Support/gascoigne-workshop"
end
EOF
mv "$tmp" "$out"
trap - EXIT
echo "$out -> $v"
