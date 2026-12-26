class Comradex < Formula
  desc "Sticky account-pool router for native Codex traffic"
  homepage "https://github.com/nicosuave/comradex"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.22.2/comradex-0.22.2-macos-arm64.tar.gz"
      sha256 "e875a01ef842b15c04ad839f1576e5097859ae813bad4e229ceff6fc9e297f5c"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.22.2/comradex-0.22.2-macos-x86_64.tar.gz"
      sha256 "64c9da8635d7375ca6fa6247e61d1c0e23c32a82816ece529c6a6b69a22ad352"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.22.2/comradex-0.22.2-linux-arm64.tar.gz"
      sha256 "f280d2f88c46a4796028d7b5dd355e8232734c001f2f59ba7961322a5f20143c"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.22.2/comradex-0.22.2-linux-x86_64.tar.gz"
      sha256 "588746296bf663d1c3374a531a0eef009ccca9992e86d4cd4561be9a23ed9306"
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
