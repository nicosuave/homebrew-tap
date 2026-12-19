class Comradex < Formula
  desc "Sticky account-pool router for native Codex traffic"
  homepage "https://github.com/nicosuave/comradex"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.6/comradex-0.20.6-macos-arm64.tar.gz"
      sha256 "520036db5fbbb0ebbda6fe1be190fc8e557bdde1f2965780b7d76bf3ec734df1"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.6/comradex-0.20.6-macos-x86_64.tar.gz"
      sha256 "33098ab924706fdf56a2abddb0c66c1d656af9f45d426efab8d9691b5c2af0be"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.6/comradex-0.20.6-linux-arm64.tar.gz"
      sha256 "6c108b979d90e53b6adbd1590fbe1857cb5c5b7e421d318085f35dada6c27ec3"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.6/comradex-0.20.6-linux-x86_64.tar.gz"
      sha256 "2c1436666484f8c4bd9d834182a79c7fde3fd9911130c9e07b88a44d4dc8f060"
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
