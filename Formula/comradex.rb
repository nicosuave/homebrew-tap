class Comradex < Formula
  desc "Sticky account-pool router for native Codex traffic"
  homepage "https://github.com/nicosuave/comradex"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.13/comradex-0.20.13-macos-arm64.tar.gz"
      sha256 "991e9627d2799fb28339134742161b78682f927385bc1145975eb48467d2652f"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.13/comradex-0.20.13-macos-x86_64.tar.gz"
      sha256 "548720e2be42997572d7a1ba5267bd64f14b0354d37adf223a93dbea6a42cf73"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.13/comradex-0.20.13-linux-arm64.tar.gz"
      sha256 "6cc908c286cda9ab502a28a772096ccc4ad7bbc9e4ec79cdc2dda0a5626b2b3e"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.13/comradex-0.20.13-linux-x86_64.tar.gz"
      sha256 "b882f07ebd81c7fe090f396836777eafce7fa3230a18e599d5ca1b78eca696b3"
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
