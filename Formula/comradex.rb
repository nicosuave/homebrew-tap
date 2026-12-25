class Comradex < Formula
  desc "Sticky account-pool router for native Codex traffic"
  homepage "https://github.com/nicosuave/comradex"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.21.0/comradex-0.21.0-macos-arm64.tar.gz"
      sha256 "2ed3c5464a9cb22c0348dd4fd86fe0fba3bd6ae02de9937fea66bdb4bd8cda37"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.21.0/comradex-0.21.0-macos-x86_64.tar.gz"
      sha256 "8771d3ca805b56e3d43f261810bbb4ccf9b6c00609530ddd3910c8aaed65418e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.21.0/comradex-0.21.0-linux-arm64.tar.gz"
      sha256 "02f1cba10c0ad9239ef8edbd943f2241f4af40dda133133888527f9dad22bd81"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.21.0/comradex-0.21.0-linux-x86_64.tar.gz"
      sha256 "4636eff9915645c14967d40f529d709aabe2e35c37080db8e191507e9c94c2a7"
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
