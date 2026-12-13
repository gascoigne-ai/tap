cask "gascoigne-workshop-beta" do
  arch arm: "arm64"

  version "0.1.0-beta.2"
  sha256 "REPLACE_WITH_APP_ZIP_SHA256"

  url "https://github.com/gascoigne-ai/gascoigne-workshop/releases/download/v#{version}/gascoigne-workshop-#{version}-darwin-#{arch}-app.zip"
  name "Gascoigne Workshop"
  desc "Desktop client for REST, WebSocket, SSE, MCP and gRPC calls (beta)"
  homepage "https://github.com/gascoigne-ai/gascoigne-workshop"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura" # TODO: set to the real minimum

  app "Gascoigne Workshop.app"
  binary "#{appdir}/Gascoigne Workshop.app/Contents/MacOS/gascoigne-workshop"

  # TODO: confirm the app's real data path
  zap trash: "~/Library/Application Support/gascoigne-workshop"
end
