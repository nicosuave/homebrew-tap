class Iceblood < Formula
  desc "Analytical SQL query engine for Apache Iceberg tables"
  homepage "https://iceblood.org"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nicosuave/iceblood/releases/download/v0.2.2/iceblood-0.2.2-macos-arm64.tar.gz"
      sha256 "5f867088cdd2ade3cd974bbea8582cd5308e3d42f4adf17c3851ac46ce22badb"
    end
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/iceblood/releases/download/v0.2.2/iceblood-0.2.2-linux-arm64.tar.gz"
      sha256 "1961261faf03cea1a2fc8be05636365c413e9e98e366c459b0299f982e702460"
    else
      url "https://github.com/nicosuave/iceblood/releases/download/v0.2.2/iceblood-0.2.2-linux-x86_64.tar.gz"
      sha256 "eb344a598c52884d9fc7764c591445fb3c3e01bf0103241ee13766e7ecc05052"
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
