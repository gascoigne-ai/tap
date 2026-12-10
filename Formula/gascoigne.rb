class Gascoigne < Formula
  desc "Token optimizer for coding agents: shrinks command output before it reaches the model"
  homepage "https://github.com/gascoigne-ai/gascoigne-cli"
  version "0.12.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/gascoigne-ai/gascoigne-cli/releases/download/v0.12.2/gascoigne_0.12.2_darwin_arm64.tar.gz"
      sha256 "535c2d565be1babf707bb693d53e4e2334e80f3b3e545dbcc64f7f5897db8b4e"
    end
    on_intel do
      url "https://github.com/gascoigne-ai/gascoigne-cli/releases/download/v0.12.2/gascoigne_0.12.2_darwin_amd64.tar.gz"
      sha256 "f97c0ebcc83463c6af988c33229d14d64c4b41e6ede8040e67743b229573e762"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gascoigne-ai/gascoigne-cli/releases/download/v0.12.2/gascoigne_0.12.2_linux_arm64.tar.gz"
      sha256 "6b7175aecf61ede88c8ff1afcab3845ced4a5866001c35ef52657b25ffc514ce"
    end
    on_intel do
      url "https://github.com/gascoigne-ai/gascoigne-cli/releases/download/v0.12.2/gascoigne_0.12.2_linux_amd64.tar.gz"
      sha256 "b63f0c425e8f3bc1e8b7828f376b1de00cf7f7ed37526fc67ecc594baa0404bf"
    end
  end

  def install
    bin.install "gascoigne"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gascoigne version")
  end
end
