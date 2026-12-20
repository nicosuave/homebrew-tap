class Comradex < Formula
  desc "Sticky account-pool router for native Codex traffic"
  homepage "https://github.com/nicosuave/comradex"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.12/comradex-0.20.12-macos-arm64.tar.gz"
      sha256 "6232fa19d3d2a78b0789ab8a1d503005a426e3dbd27595c5bd271e11c0fa8770"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.12/comradex-0.20.12-macos-x86_64.tar.gz"
      sha256 "01ba78b247b9dc90d4ade2badfabd7758fb08d02cfcf91eff16df1ecc29c2387"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.12/comradex-0.20.12-linux-arm64.tar.gz"
      sha256 "a2710c0b1992753450625ce458062565f359d900e28beb872cbc2ca510cbffc2"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.12/comradex-0.20.12-linux-x86_64.tar.gz"
      sha256 "e5491486e4b42bb8ac55d14fe2a8a2b2e8157fedbf0f079a4e2e588957d26485"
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
