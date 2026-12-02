#!/usr/bin/env bash
# Rewrite Formula/gascoigne.rb for a released version, from that release's checksums.txt.
# usage: scripts/update-formula.sh 0.12.0   (no leading v)
set -euo pipefail

v=${1:?usage: update-formula.sh <version without v>}
repo=gascoigne-ai/gascoigne-cli
base=https://github.com/$repo/releases/download/v$v
here=$(cd "$(dirname "$0")/.." && pwd)

sums=$(curl -fsSL "$base/checksums.txt")

sha() { # os arch
  local f=gascoigne_${v}_$1_$2.tar.gz s
  s=$(awk -v f="$f" '$2 == f { print $1 }' <<<"$sums")
  [ -n "$s" ] || { echo "no checksum for $f" >&2; exit 1; }
  echo "$s"
}

cat >"$here/Formula/gascoigne.rb" <<EOF
class Gascoigne < Formula
  desc "Token optimizer for coding agents: shrinks command output before it reaches the model"
  homepage "https://github.com/$repo"
  version "$v"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "$base/gascoigne_${v}_darwin_arm64.tar.gz"
      sha256 "$(sha darwin arm64)"
    end
    on_intel do
      url "$base/gascoigne_${v}_darwin_amd64.tar.gz"
      sha256 "$(sha darwin amd64)"
    end
  end

  on_linux do
    on_arm do
      url "$base/gascoigne_${v}_linux_arm64.tar.gz"
      sha256 "$(sha linux arm64)"
    end
    on_intel do
      url "$base/gascoigne_${v}_linux_amd64.tar.gz"
      sha256 "$(sha linux amd64)"
    end
  end

  def install
    bin.install "gascoigne"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gascoigne version")
  end
end
EOF
echo "Formula/gascoigne.rb -> $v"
