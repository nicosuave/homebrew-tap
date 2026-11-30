class Comradex < Formula
  desc "Sticky account-pool router for native Codex traffic"
  homepage "https://github.com/nicosuave/comradex"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.1/comradex-0.20.1-macos-arm64.tar.gz"
      sha256 "a18c7715d136c906efb16558519e0f7e0731a8f1fc12738fd9b4b0eb6b61ea6f"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.1/comradex-0.20.1-macos-x86_64.tar.gz"
      sha256 "781d50652d5a0dc0fd76011394d5c68b5dfcd84ccfcf566b267475ff1c45739b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.1/comradex-0.20.1-linux-arm64.tar.gz"
      sha256 "57494b865a4a6e500d753fe6bd754669026f0c9649f49eeb4f4abffabcc00a9b"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.1/comradex-0.20.1-linux-x86_64.tar.gz"
      sha256 "ab27c3757a0e1f2ca41919d89dec9f8be310f5a8ad964572e0432d9d91151b98"
    end
  end

  def install
    bin.install "comradex"
  end

  def caveats
    <<~EOS
      Create a configuration before starting Comradex:
        comradex init
    EOS
  end

  test do
    assert_match "comradex", shell_output("#{bin}/comradex --version")
  end
end
