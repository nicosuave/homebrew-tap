class Comradex < Formula
  desc "Sticky account-pool router for native Codex traffic"
  homepage "https://github.com/nicosuave/comradex"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.18/comradex-0.20.18-macos-arm64.tar.gz"
      sha256 "007746dcefd1d7f9748ef5513bf0cf7e2473be7a57ff2aeaae04aaf81b4ac09f"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.18/comradex-0.20.18-macos-x86_64.tar.gz"
      sha256 "531de10305a321d0ed4350c13e5bd2b50956348fc1779b42ba7f813f77a60b61"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.18/comradex-0.20.18-linux-arm64.tar.gz"
      sha256 "a2db07dcb42e5849d3c29d07471408e6289ee2d979281070430feac8d59465e0"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.18/comradex-0.20.18-linux-x86_64.tar.gz"
      sha256 "c37dd226e681038eb6bc7232253861ebceb651c0f4f8738255b39ff945ec458b"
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
