class Iceblood < Formula
  desc "Analytical SQL query engine for Apache Iceberg tables"
  homepage "https://iceblood.org"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nicosuave/iceblood/releases/download/v0.2.0/iceblood-0.2.0-macos-arm64.tar.gz"
      sha256 "dccac52fbcfc5e93c3db45508c35085acf7002979ce73bc712dfb236d446c588"
    end
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/iceblood/releases/download/v0.2.0/iceblood-0.2.0-linux-arm64.tar.gz"
      sha256 "59ff236e40ca43406a3c582082a37c281ac227c0053a3825a9d3dab36590161a"
    else
      url "https://github.com/nicosuave/iceblood/releases/download/v0.2.0/iceblood-0.2.0-linux-x86_64.tar.gz"
      sha256 "76732cd2589fb16dce9f4b31b0df8d805616491f8a0b8f5ae39d98eb2e48620e"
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
