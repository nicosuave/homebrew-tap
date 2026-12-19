class Comradex < Formula
  desc "Sticky account-pool router for native Codex traffic"
  homepage "https://github.com/nicosuave/comradex"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.5/comradex-0.20.5-macos-arm64.tar.gz"
      sha256 "27521a6399572ce353fd8650218a7fdcd2d2153154af4c18c4e6831454fc5e00"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.5/comradex-0.20.5-macos-x86_64.tar.gz"
      sha256 "14be42c1866a2a5fcebafc2119f9d538988df2b286083af1d05fa8eeae50a391"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.5/comradex-0.20.5-linux-arm64.tar.gz"
      sha256 "e53f77a7fb9a902e9e99d9c5b35a1579b0b26684a85328b861ae24a4bb601731"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.5/comradex-0.20.5-linux-x86_64.tar.gz"
      sha256 "8e75ff20c3e4fe9502aff032dd28640c5474961a84d32d41b6bfe3a624de93cc"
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
