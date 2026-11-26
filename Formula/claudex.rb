class Claudex < Formula
  desc "Claude app-server facade for the Codex desktop"
  homepage "https://github.com/nicosuave/claudex"
  version "0.2.18"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/claudex/releases/download/v0.2.18/claudex-0.2.18-macos-arm64.tar.gz"
      sha256 "8654a444833f0e0e72ba99a21d53e6c0a972b9c5f8228674ded110a82c3d4461"
    else
      url "https://github.com/nicosuave/claudex/releases/download/v0.2.18/claudex-0.2.18-macos-x86_64.tar.gz"
      sha256 "d5913ed0bd3eecfbacda780f28e483741815be36440fe371bed3c2f1abaa1894"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/claudex/releases/download/v0.2.18/claudex-0.2.18-linux-arm64.tar.gz"
      sha256 "964c437feb7cdc32e265ed552dd9e64c074b36d2af9b2de2abc143fa2a9c72e7"
    else
      url "https://github.com/nicosuave/claudex/releases/download/v0.2.18/claudex-0.2.18-linux-x86_64.tar.gz"
      sha256 "b7a0ddd02fd636e28ae4f23b89290399847cfc893a787da4e1f424686c47800a"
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
