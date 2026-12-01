class Comradex < Formula
  desc "Sticky account-pool router for native Codex traffic"
  homepage "https://github.com/nicosuave/comradex"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.2/comradex-0.20.2-macos-arm64.tar.gz"
      sha256 "c1e1b1f2914579a675b4758f9eed575a51e85f9c3bc1ec45cf83c8120a8e5ff4"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.2/comradex-0.20.2-macos-x86_64.tar.gz"
      sha256 "e906bcb67893f1ed947dd954ac5c51b153f2f080d93b2245429aa2c1d10664c9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.2/comradex-0.20.2-linux-arm64.tar.gz"
      sha256 "07429e1a445f5e3765fa41454bbc900ae23e457d41c0d013e17b504ba2a0cfbb"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.2/comradex-0.20.2-linux-x86_64.tar.gz"
      sha256 "48840e55de8fb22a92e57b4b8d009bafebd05f087263f907bfbd9e55a078cff5"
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
