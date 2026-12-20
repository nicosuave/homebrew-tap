class Comradex < Formula
  desc "Sticky account-pool router for native Codex traffic"
  homepage "https://github.com/nicosuave/comradex"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.17/comradex-0.20.17-macos-arm64.tar.gz"
      sha256 "fc0775d8c51e5d2400ef1f136133d60694178cdd6fb3f7a881c9ed4d6c7900e4"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.17/comradex-0.20.17-macos-x86_64.tar.gz"
      sha256 "c6c3ff5775b0a2d0bdd2c2ff29fd7c158ddc19c38129776d128be92d92909322"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.17/comradex-0.20.17-linux-arm64.tar.gz"
      sha256 "129c99b6850ce66bc6a275bb6ab9f72abaefedd60a39365d607d35f57eaad0eb"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.17/comradex-0.20.17-linux-x86_64.tar.gz"
      sha256 "986c2f1ee16a7be36eb4ec239a3b1d9a694e68d56ea8da8b1e6ab44c732d4181"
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
