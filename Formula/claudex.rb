class Claudex < Formula
  desc "Claude app-server facade for the Codex desktop"
  homepage "https://github.com/nicosuave/claudex"
  version "0.2.17"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/claudex/releases/download/v0.2.17/claudex-0.2.17-macos-arm64.tar.gz"
      sha256 "8abd60535429581aa4a8511d3d976bd5238fb71761f17ac3e4b677b61cc4873d"
    else
      url "https://github.com/nicosuave/claudex/releases/download/v0.2.17/claudex-0.2.17-macos-x86_64.tar.gz"
      sha256 "1db712bcac95c57b326b1e5451df17cff1f898e623724b83e5b2a9b66cfd36e5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/claudex/releases/download/v0.2.17/claudex-0.2.17-linux-arm64.tar.gz"
      sha256 "711c349cdb3ce4b79109ec211e6f617d174341db49bff6247f9fc47c916a1554"
    else
      url "https://github.com/nicosuave/claudex/releases/download/v0.2.17/claudex-0.2.17-linux-x86_64.tar.gz"
      sha256 "20ada74b6a5323485d26dfafda10cfa4772451632953cd639fef112d2d6f2d62"
    end
  end

  def install
    bin.install "claudex"
    pkgshare.install "NOTICE", "licenses"
  end

  def caveats
    <<~EOS
      macOS desktop setup requires Codex, authenticated Claude Code, and Remote Login:
        claudex install
        claudex doctor

      Linux supports the stdio server; desktop installation requires macOS.
    EOS
  end

  test do
    assert_match "claude-codex-server #{version}", shell_output("#{bin}/claudex --version")
    assert_match "install", shell_output("#{bin}/claudex install --help")
  end
end
