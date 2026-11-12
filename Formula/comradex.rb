class Comradex < Formula
  desc "Sticky account-pool router for native Codex traffic"
  homepage "https://github.com/nicosuave/comradex"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.19.5/comradex-0.19.5-macos-arm64.tar.gz"
      sha256 "0312ea367616ff24459b2c88f6983f5954196ef022952d136b09e2cfae0c6be0"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.19.5/comradex-0.19.5-macos-x86_64.tar.gz"
      sha256 "2d1a5c3c10eded151ae8da9e108e361027d78efd955b54123f41095c7944e48a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.19.5/comradex-0.19.5-linux-arm64.tar.gz"
      sha256 "cbba7b977b5afab9188e43550e77187c4585330e7025d0c7f6876bdb87e258b8"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.19.5/comradex-0.19.5-linux-x86_64.tar.gz"
      sha256 "1f17a8fbac23cd8bc7e1785ff2a71bfc13b882d0be699ec72a60506ab25397c9"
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
