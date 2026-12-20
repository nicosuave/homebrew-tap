class Comradex < Formula
  desc "Sticky account-pool router for native Codex traffic"
  homepage "https://github.com/nicosuave/comradex"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.8/comradex-0.20.8-macos-arm64.tar.gz"
      sha256 "2da381e4f3a8b185806ddd69e7279c34e2510e69fe5dfb1346b55fc071cf8ad7"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.8/comradex-0.20.8-macos-x86_64.tar.gz"
      sha256 "17e1edbd5bfc8eea0e151705afc0a017ae034977566de29cd231f969ac3970bb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.8/comradex-0.20.8-linux-arm64.tar.gz"
      sha256 "54ebb6b4e1f5faa8d6f0929dbb52bf729f0ba60c69735e0579c88b3f670ed813"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.8/comradex-0.20.8-linux-x86_64.tar.gz"
      sha256 "1076d993d53591aa6265715ed268d35acce68cb27fe0d5faed80788e812e5208"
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
