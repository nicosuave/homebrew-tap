class Comradex < Formula
  desc "Sticky account-pool router for native Codex traffic"
  homepage "https://github.com/nicosuave/comradex"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.19.6/comradex-0.19.6-macos-arm64.tar.gz"
      sha256 "392ab988c7b5c8e9ce03b20b2eaffdf6122c1c7bf221c476c03539a4b3390e9f"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.19.6/comradex-0.19.6-macos-x86_64.tar.gz"
      sha256 "fcf49b79aa1359c773ffaf828175fa454254929f44b6d123230ee599f81d85fe"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.19.6/comradex-0.19.6-linux-arm64.tar.gz"
      sha256 "0bc73a65989cbe26b2b11cc48d88db483552ed48e1acff8baca3d0d63c947c9c"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.19.6/comradex-0.19.6-linux-x86_64.tar.gz"
      sha256 "ea2c1d88df4214a187d6e7d29c8396a14bdc63a6063eec7801fbbe32c20bd0f1"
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
