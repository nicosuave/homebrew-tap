class Iceblood < Formula
  desc "Analytical SQL query engine for Apache Iceberg tables"
  homepage "https://iceblood.org"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nicosuave/iceblood/releases/download/v0.5.1/iceblood-0.5.1-macos-arm64.tar.gz"
      sha256 "04f27f079d673428a27ce9ed6b10f23911362f6b75c812715e91ca5d2b2f2c40"
    end
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/iceblood/releases/download/v0.5.1/iceblood-0.5.1-linux-arm64.tar.gz"
      sha256 "3fad79cffe228924a07e271d8d5087bcd52af7b72393621c042d71d14d4a909d"
    else
      url "https://github.com/nicosuave/iceblood/releases/download/v0.5.1/iceblood-0.5.1-linux-x86_64.tar.gz"
      sha256 "fdfc864ac3146815e57cca54a9abaa84665e5a7fe2a3512645fdb454140bf4fc"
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
