class Iceblood < Formula
  desc "Analytical SQL query engine for Apache Iceberg tables"
  homepage "https://iceblood.org"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nicosuave/iceblood/releases/download/v0.5.0/iceblood-0.5.0-macos-arm64.tar.gz"
      sha256 "e71ab0c01d3599436130b718da5a8f64eced6b9a4beab58380975638f4488dac"
    end
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/iceblood/releases/download/v0.5.0/iceblood-0.5.0-linux-arm64.tar.gz"
      sha256 "cdf927b53278f62f448a23f17886f7c46cf1bd20918c5a4ea2ebd3fdc7b32f8d"
    else
      url "https://github.com/nicosuave/iceblood/releases/download/v0.5.0/iceblood-0.5.0-linux-x86_64.tar.gz"
      sha256 "3299d40ae4ac24c0d9917f9895199c74275f62e60d45b184bc8b652e5f0291b6"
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
