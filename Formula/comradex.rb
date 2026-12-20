class Comradex < Formula
  desc "Sticky account-pool router for native Codex traffic"
  homepage "https://github.com/nicosuave/comradex"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.16/comradex-0.20.16-macos-arm64.tar.gz"
      sha256 "af1bb3c963ede2b91332788c47ac8b9cf12e48e8e59720a66e8c6f9b3c9c18ce"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.16/comradex-0.20.16-macos-x86_64.tar.gz"
      sha256 "888bf7244cad60e7af0539d61f4713b3c3253f35c54b229ac85413f978cb56b3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.16/comradex-0.20.16-linux-arm64.tar.gz"
      sha256 "bb133d1877207691bb1b76c314ce888cefb3905f3b6d17ebe344339f764f5617"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.16/comradex-0.20.16-linux-x86_64.tar.gz"
      sha256 "bfa93f84867d87193adeb62ef5c29b358c0042d058416411788e11139d2a87e7"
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
