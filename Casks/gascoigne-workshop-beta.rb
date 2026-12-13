cask "gascoigne-workshop-beta" do
  version "0.1.0-beta.2"
  sha256 "803a990043564bcd733730fadb265c93a045c833b1515d8ef7e0dd8d281cd8ef"

  url "https://github.com/gascoigne-ai/gascoigne-workshop/releases/download/v#{version}/gascoigne-workshop-#{version}-macos-arm64.zip"
  name "Gascoigne Workshop"
  desc "Desktop client for REST, WebSocket, SSE, MCP and gRPC calls (beta)"
  homepage "https://github.com/gascoigne-ai/gascoigne-workshop"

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
