class Gascoigne < Formula
  desc "Token optimizer for coding agents: shrinks command output before it reaches the model"
  homepage "https://github.com/gascoigne-ai/gascoigne-cli"
  version "0.12.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/gascoigne-ai/gascoigne-cli/releases/download/v0.12.0/gascoigne_0.12.0_darwin_arm64.tar.gz"
      sha256 "c06881365a56f01228eb369a0f168764df8c16e7ca4c5c515e542d9dccaa892a"
    end
    on_intel do
      url "https://github.com/gascoigne-ai/gascoigne-cli/releases/download/v0.12.0/gascoigne_0.12.0_darwin_amd64.tar.gz"
      sha256 "02e28c40d9b2c969542e038452240777211e11fe870c1bdb52e02edd22159c92"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gascoigne-ai/gascoigne-cli/releases/download/v0.12.0/gascoigne_0.12.0_linux_arm64.tar.gz"
      sha256 "e30647467ec92613354cc293cba34dabc0cca1031e661360c502339483401a85"
    end
    on_intel do
      url "https://github.com/gascoigne-ai/gascoigne-cli/releases/download/v0.12.0/gascoigne_0.12.0_linux_amd64.tar.gz"
      sha256 "bb3d44f17e6225c7ce0bbcae988e09e5203a2a3d5dc5228ed6598d578edd6022"
    end
  end

  def install
    bin.install "gascoigne"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gascoigne version")
  end
end
