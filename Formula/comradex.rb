class Comradex < Formula
  desc "Sticky account-pool router for native Codex traffic"
  homepage "https://github.com/nicosuave/comradex"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.11/comradex-0.20.11-macos-arm64.tar.gz"
      sha256 "392438c8ec2e08cafa2146363ee9bb69a5f618df8c25f0a2713046637e0f7ae1"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.11/comradex-0.20.11-macos-x86_64.tar.gz"
      sha256 "74da835ff5951a5d03d3d9f72b85ea7a0a13916cfa7d384cfe9028f33e9bcf1b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.11/comradex-0.20.11-linux-arm64.tar.gz"
      sha256 "f10a86f41bfc7024250e8ca194fd3018bc5d42ccb9cca2c020f47da0d8cbeec3"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.11/comradex-0.20.11-linux-x86_64.tar.gz"
      sha256 "c05faf9897607374c6812f3f4651f85ce5bc4de43ebe6f2e42477344c01001f7"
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
