class Comradex < Formula
  desc "Sticky account-pool router for native Codex traffic"
  homepage "https://github.com/nicosuave/comradex"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.19.7/comradex-0.19.7-macos-arm64.tar.gz"
      sha256 "6f6b62ef6b2d5f0c1c4968f1e8a80d4b4d521ede161371fa8b971f95143c1f77"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.19.7/comradex-0.19.7-macos-x86_64.tar.gz"
      sha256 "b1c793b511c8042a39ceb02eaddfa9b810b5de827366a098e7bc2572bb338899"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.19.7/comradex-0.19.7-linux-arm64.tar.gz"
      sha256 "13e8a26f00519fa72a9066ba5d187f5219984af1e97cbafef400776d03baede5"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.19.7/comradex-0.19.7-linux-x86_64.tar.gz"
      sha256 "1804fb0933653e3e6bf4b3883bd9f7c11215beaf00337eb0c80e3d7dc9bfb10f"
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
