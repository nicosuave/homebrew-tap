class Comradex < Formula
  desc "Sticky account-pool router for native Codex traffic"
  homepage "https://github.com/nicosuave/comradex"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.3/comradex-0.20.3-macos-arm64.tar.gz"
      sha256 "99516391d46435edd3f81dc6d6451953aacfe305e184589f4e3b18ee039b5055"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.3/comradex-0.20.3-macos-x86_64.tar.gz"
      sha256 "5c45cce499345e0a7e05ff404eae747d2360fb8604de6904ed30c569fecab2a1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.3/comradex-0.20.3-linux-arm64.tar.gz"
      sha256 "edf547930d101302d0189cc84c09454f0400b787772909d3d633cdbbb35a762d"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.3/comradex-0.20.3-linux-x86_64.tar.gz"
      sha256 "29094381fa296b22c74bbef8d5a6cc7fa2036650d054d2c4078313d5edaac828"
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
