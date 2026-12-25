class Iceblood < Formula
  desc "Analytical SQL query engine for Apache Iceberg tables"
  homepage "https://iceblood.org"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nicosuave/iceblood/releases/download/v0.1.1/iceblood-0.1.1-macos-arm64.tar.gz"
      sha256 "7dc1e8555d4b7a365462cda97b55dca65faf0a0b2c2281e9ff8497a08f31ff68"
    end
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/iceblood/releases/download/v0.1.1/iceblood-0.1.1-linux-arm64.tar.gz"
      sha256 "d8a7809255211730541c366762209155df9d0ff60006660354bae548bcde1a4d"
    else
      url "https://github.com/nicosuave/iceblood/releases/download/v0.1.1/iceblood-0.1.1-linux-x86_64.tar.gz"
      sha256 "efe6b4931c36f150929a47ab030ddb57b29bee66a887e3fb02356bd3a22d360b"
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
