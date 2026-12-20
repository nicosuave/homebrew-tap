class Comradex < Formula
  desc "Sticky account-pool router for native Codex traffic"
  homepage "https://github.com/nicosuave/comradex"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.14/comradex-0.20.14-macos-arm64.tar.gz"
      sha256 "a6f97b152eb94ecf74817fd3c66c8d59c47e7d60cb28e1de2841d9ef316ab3d7"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.14/comradex-0.20.14-macos-x86_64.tar.gz"
      sha256 "a12743ed720cc2ff687bb0378d71bdfab89e5cca26c76d411df7f17cdff55da8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.14/comradex-0.20.14-linux-arm64.tar.gz"
      sha256 "2288160306b8d9913fc7cf4da8d047244362eaebaa30093d18aae66258e3f48d"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.14/comradex-0.20.14-linux-x86_64.tar.gz"
      sha256 "ab409e79af50c901acae744c8d5a7f5c4b4f6ecfaab1088392e37e4fcee0e8f8"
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
