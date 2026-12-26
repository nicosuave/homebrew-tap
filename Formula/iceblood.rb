class Iceblood < Formula
  desc "Analytical SQL query engine for Apache Iceberg tables"
  homepage "https://iceblood.org"
  version "0.1.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nicosuave/iceblood/releases/download/v0.1.5/iceblood-0.1.5-macos-arm64.tar.gz"
      sha256 "e1c6fdfbec66634059a13561ab7136a83338a41a7aef8278af772c28cb978b07"
    end
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/iceblood/releases/download/v0.1.5/iceblood-0.1.5-linux-arm64.tar.gz"
      sha256 "3793daf97f9ad5a7376016acee3a623bb2ef2d8b73a7d03130a5f412381e615b"
    else
      url "https://github.com/nicosuave/iceblood/releases/download/v0.1.5/iceblood-0.1.5-linux-x86_64.tar.gz"
      sha256 "7f9b4bfb4197e3446320988cb58e39b580cff9dbd8cda8f62781a3c8dbdbf0ef"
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
