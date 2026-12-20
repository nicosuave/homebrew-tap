class Comradex < Formula
  desc "Sticky account-pool router for native Codex traffic"
  homepage "https://github.com/nicosuave/comradex"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.15/comradex-0.20.15-macos-arm64.tar.gz"
      sha256 "75150269b73d74135987acb8f15cd0cadc388ba18720be1bc968769b637cc025"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.15/comradex-0.20.15-macos-x86_64.tar.gz"
      sha256 "4dd195be2af8ce4e146429194333f7b56e2f89c01b1a8c382a6a69572152b6b5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.15/comradex-0.20.15-linux-arm64.tar.gz"
      sha256 "774506dfa571cea6efd091a637ab0083d5d58d257d8171e4da761f1532b54d27"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.15/comradex-0.20.15-linux-x86_64.tar.gz"
      sha256 "721497e3bd9978ef2098828754f3569b2d22496aff2093daa23d1d35bc7b1193"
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
