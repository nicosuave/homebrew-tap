class Iceblood < Formula
  desc "Analytical SQL query engine for Apache Iceberg tables"
  homepage "https://iceblood.org"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nicosuave/iceblood/releases/download/v0.4.0/iceblood-0.4.0-macos-arm64.tar.gz"
      sha256 "6bea7d7adc8b3fe7672c68405b9fd3d6dc6ff33d6098053cad0cd3509888189b"
    end
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/iceblood/releases/download/v0.4.0/iceblood-0.4.0-linux-arm64.tar.gz"
      sha256 "02a355b225937d297c41a94c74aa28740c5be0f8cf7339f2c6b37b4ca265a0fc"
    else
      url "https://github.com/nicosuave/iceblood/releases/download/v0.4.0/iceblood-0.4.0-linux-x86_64.tar.gz"
      sha256 "808f7a10730236243eb5e9b24babdba6ae6d44b04321eca555c7b53f752a8d6f"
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
