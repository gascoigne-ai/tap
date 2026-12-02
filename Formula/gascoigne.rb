class Gascoigne < Formula
  desc "Token optimizer for coding agents: shrinks command output before it reaches the model"
  homepage "https://github.com/gascoigne-ai/gascoigne-cli"
  version "0.12.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/gascoigne-ai/gascoigne-cli/releases/download/v0.12.1/gascoigne_0.12.1_darwin_arm64.tar.gz"
      sha256 "5cf04a0aff0a3767bb08305654b8a5500456f1ac2acb442f6c2eb4171ccb6f20"
    end
    on_intel do
      url "https://github.com/gascoigne-ai/gascoigne-cli/releases/download/v0.12.1/gascoigne_0.12.1_darwin_amd64.tar.gz"
      sha256 "334f09580a856de753f8c3ede08c48d27fa0fa38041465118e0a8c4f258abd0e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gascoigne-ai/gascoigne-cli/releases/download/v0.12.1/gascoigne_0.12.1_linux_arm64.tar.gz"
      sha256 "bd4b9aca145faf0b2f0f2fe9f3e8dd42584d5631b833830481a956a715fe6b2f"
    end
    on_intel do
      url "https://github.com/gascoigne-ai/gascoigne-cli/releases/download/v0.12.1/gascoigne_0.12.1_linux_amd64.tar.gz"
      sha256 "79c229eb5a1f7335014cc58c0dfb894602c79ec917b859ed7be6d648a6211f44"
    end
  end

  def install
    bin.install "gascoigne"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gascoigne version")
  end
end
