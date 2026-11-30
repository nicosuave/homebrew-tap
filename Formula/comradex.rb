class Comradex < Formula
  desc "Sticky account-pool router for native Codex traffic"
  homepage "https://github.com/nicosuave/comradex"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.0/comradex-0.20.0-macos-arm64.tar.gz"
      sha256 "8852a7729c946100747dc926ef51a8a80e18953d43bed293bc705049c81e8d76"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.0/comradex-0.20.0-macos-x86_64.tar.gz"
      sha256 "e766f363f9997e549e810e50955ad86a45b507665a218109b6fd00348ada4a59"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.0/comradex-0.20.0-linux-arm64.tar.gz"
      sha256 "6b485425c76a2311bc9d0adb97516f07928cf61a31b76e4f9d53b5d4c6bdcae6"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.0/comradex-0.20.0-linux-x86_64.tar.gz"
      sha256 "ba1a8b1fc3554b5d4cbbbac12456099539e46278a932d2b85ec092985a967deb"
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
