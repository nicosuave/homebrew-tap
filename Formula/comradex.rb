class Comradex < Formula
  desc "Sticky account-pool router for native Codex traffic"
  homepage "https://github.com/nicosuave/comradex"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.10/comradex-0.20.10-macos-arm64.tar.gz"
      sha256 "a13b5d2ae27550ae9010fc46a24f9cd6a2f5c93b63601a78bc0a30212fb7dddd"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.10/comradex-0.20.10-macos-x86_64.tar.gz"
      sha256 "0ef4670d5f6ce58d40990a43d8f7195b9fd9728ac3527f359b51591c786ada45"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.10/comradex-0.20.10-linux-arm64.tar.gz"
      sha256 "3d1e1f5ac39a7efac5cee8aae8a53a65156c6bd993a607c61e180fed57336b93"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.10/comradex-0.20.10-linux-x86_64.tar.gz"
      sha256 "17d23fc5141658120c0b5fcb4c0646bd1320fc215444e8deba8574202098111c"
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
