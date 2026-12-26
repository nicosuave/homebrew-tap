class Comradex < Formula
  desc "Sticky account-pool router for native Codex traffic"
  homepage "https://github.com/nicosuave/comradex"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.22.1/comradex-0.22.1-macos-arm64.tar.gz"
      sha256 "c2a62e87eaff84d18387cf8bcd7428e83720adb38d85d88e4128f8dba2223e61"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.22.1/comradex-0.22.1-macos-x86_64.tar.gz"
      sha256 "9164f0a1345f5715f6fd48597328bfbd98fe38d744b512a8df49021258a7149e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.22.1/comradex-0.22.1-linux-arm64.tar.gz"
      sha256 "ac11fb893f9181a59966931bf162a604367c6297f1e727faf628bf5f5a4240ce"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.22.1/comradex-0.22.1-linux-x86_64.tar.gz"
      sha256 "2c905c61c14b986fa9071ce0d4bb6fe26614227fca6fcd5911653ca72b0f0040"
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
