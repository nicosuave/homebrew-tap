class Comradex < Formula
  desc "Sticky account-pool router for native Codex traffic"
  homepage "https://github.com/nicosuave/comradex"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.9/comradex-0.20.9-macos-arm64.tar.gz"
      sha256 "5ffdd4bfdeea482f8a36855d3655d5b7a76a4e8ecd8b8f798e23248bde02ded9"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.9/comradex-0.20.9-macos-x86_64.tar.gz"
      sha256 "1342566accc4ff17352d55a2c5d6ddde0e7d99adfd65ae673dc6ac35b1974e33"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.9/comradex-0.20.9-linux-arm64.tar.gz"
      sha256 "470d81fc760c439ae3295c4e15b95ce49b46157be6807841c604f9f8ebfaab22"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.9/comradex-0.20.9-linux-x86_64.tar.gz"
      sha256 "05763eba39c66b48258bb7af5e888e5097ce9f0f3faeb45f0dc905074ad331dd"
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
