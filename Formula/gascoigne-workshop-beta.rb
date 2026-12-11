class GascoigneWorkshopBeta < Formula
  desc "Desktop client for REST, WebSocket, SSE, MCP and gRPC calls (beta)"
  homepage "https://github.com/gascoigne-ai/gascoigne-workshop"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    # brew's style allows url and sha256 in an on_arm block, not directly in on_macos.
    on_arm do
      url "https://github.com/gascoigne-ai/gascoigne-workshop/releases/download/v0.1.0-beta.2/gascoigne-workshop-0.1.0-beta.2-darwin-arm64.tar.gz"
      sha256 "f4ca82844f422fcc29297374f781b50c3ba690ed368af01b969524bf414ffcb8"

      resource "wgpu-native" do
        url "https://github.com/gfx-rs/wgpu-native/releases/download/v29.0.1.1/wgpu-macos-aarch64-release.zip"
        sha256 "a5797a37b1adf720bcd5dcffb291edbbd5b7b14be0a3874c28e6393a655a7a3e"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gascoigne-ai/gascoigne-workshop/releases/download/v0.1.0-beta.2/gascoigne-workshop-0.1.0-beta.2-linux-arm64.tar.gz"
      sha256 "68af056ed88c38c01ed82883df9afd1754924267a2bb1bbb7d19fb71d2ff46d8"

      resource "wgpu-native" do
        url "https://github.com/gfx-rs/wgpu-native/releases/download/v29.0.1.1/wgpu-linux-aarch64-release.zip"
        sha256 "015fcdf1dbae82e614a783cc38017e5399ae0927a889fe9b69c9b664bc61b47a"
      end
    end
    on_intel do
      url "https://github.com/gascoigne-ai/gascoigne-workshop/releases/download/v0.1.0-beta.2/gascoigne-workshop-0.1.0-beta.2-linux-amd64.tar.gz"
      sha256 "99bae54bc5381232a1e1aaf6ba7dd36870584d184bb68e8a7d4f8faf9c4704aa"

      resource "wgpu-native" do
        url "https://github.com/gfx-rs/wgpu-native/releases/download/v29.0.1.1/wgpu-linux-x86_64-release.zip"
        sha256 "95a4d90c071005a98d03eab348beaa6b07e16eb00d1dcdb9f8348f75eb97ec5a"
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
