class Iceblood < Formula
  desc "Analytical SQL query engine for Apache Iceberg tables"
  homepage "https://iceblood.org"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nicosuave/iceblood/releases/download/v0.2.1/iceblood-0.2.1-macos-arm64.tar.gz"
      sha256 "045d1cb364aa746f1e71cc1e06894b9bc36a3616c5933aad976e21cde7cd138d"
    end
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/iceblood/releases/download/v0.2.1/iceblood-0.2.1-linux-arm64.tar.gz"
      sha256 "6c45b178fabec831d1dbc6bb75c0871e3dc940bc3b13d3efb78fb042903a75f3"
    else
      url "https://github.com/nicosuave/iceblood/releases/download/v0.2.1/iceblood-0.2.1-linux-x86_64.tar.gz"
      sha256 "c0d6c969766d8d69c45bd4666181abf38718be3d9d4a8e3ad65bcfc6e6673221"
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
