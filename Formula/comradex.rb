class Comradex < Formula
  desc "Sticky account-pool router for native Codex traffic"
  homepage "https://github.com/nicosuave/comradex"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.4/comradex-0.20.4-macos-arm64.tar.gz"
      sha256 "df7a3418225b5710b5b8b5266849f6c8bf1b082724a6a796ef82f44f5d133fc9"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.4/comradex-0.20.4-macos-x86_64.tar.gz"
      sha256 "369cd8ee01a5551ec32b699e18cdd5e24b129d6b31c2fb702966aac2015ae063"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.4/comradex-0.20.4-linux-arm64.tar.gz"
      sha256 "9f70cc8a90bb4f95ef5dd5a26395f5f7fa942fa65b84fc9f2c8facc3b00845a4"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.4/comradex-0.20.4-linux-x86_64.tar.gz"
      sha256 "47ae0489724acb754759336e6766779a63d863ca8c8714ab7852253a62516bec"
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
