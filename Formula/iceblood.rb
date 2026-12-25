class Iceblood < Formula
  desc "Analytical SQL query engine for Apache Iceberg tables"
  homepage "https://iceblood.org"
  version "0.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nicosuave/iceblood/releases/download/v0.1.3/iceblood-0.1.3-macos-arm64.tar.gz"
      sha256 "997fde753dfe9dd07dcb6112009e55de28825f7e94bd3d309022a621670e917e"
    end
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/iceblood/releases/download/v0.1.3/iceblood-0.1.3-linux-arm64.tar.gz"
      sha256 "8b002105729b336dfef2e99acfe1d6da8643b0c7c08b55cc09dcedc1b81c9e65"
    else
      url "https://github.com/nicosuave/iceblood/releases/download/v0.1.3/iceblood-0.1.3-linux-x86_64.tar.gz"
      sha256 "ed9773f4433adb70898b8799847453b5e3eb7e9bbff7b46a4441d1eddf4f9099"
    end
  end

  def install
    bin.install "iceblood"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/iceblood --version")
    assert_match "42", shell_output("#{bin}/iceblood 'select 40 + 2'")
  end
end
