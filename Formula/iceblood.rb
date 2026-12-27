class Iceblood < Formula
  desc "Analytical SQL query engine for Apache Iceberg tables"
  homepage "https://iceblood.org"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nicosuave/iceblood/releases/download/v0.3.0/iceblood-0.3.0-macos-arm64.tar.gz"
      sha256 "ce2c510aa80d341cb131f6b7420f0c5580e03929b509091c5e07210d35627dde"
    end
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/iceblood/releases/download/v0.3.0/iceblood-0.3.0-linux-arm64.tar.gz"
      sha256 "3a93e55e1e236d29e00546977908bbcf0fc558f27a5db4931b7dd51ec748f0d3"
    else
      url "https://github.com/nicosuave/iceblood/releases/download/v0.3.0/iceblood-0.3.0-linux-x86_64.tar.gz"
      sha256 "57d45df4df128cb2d6614a49cbdc6fa1ff07af8aafd598bf2c282b4cd0a0223f"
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
