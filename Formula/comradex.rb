class Comradex < Formula
  desc "Sticky account-pool router for native Codex traffic"
  homepage "https://github.com/nicosuave/comradex"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.23.0/comradex-0.23.0-macos-arm64.tar.gz"
      sha256 "a1109404557e9b05caf549a7167609bc775d19734396887af5fd840cfb0c68e4"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.23.0/comradex-0.23.0-macos-x86_64.tar.gz"
      sha256 "b5d442118777f53ea6dba25e3529371d7c99a5ca781097ef379135ba200b757f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.23.0/comradex-0.23.0-linux-arm64.tar.gz"
      sha256 "1788a735dd3538dec8ac7fefab633aa6d5e7712931fd8539bdc50ada58f638f6"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.23.0/comradex-0.23.0-linux-x86_64.tar.gz"
      sha256 "77cc5440c72d76d321282086befd95f85d758eb2861f6479dcb6e778d02dfada"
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
