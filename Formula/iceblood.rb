class Iceblood < Formula
  desc "Analytical SQL query engine for Apache Iceberg tables"
  homepage "https://iceblood.org"
  version "0.4.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nicosuave/iceblood/releases/download/v0.4.2/iceblood-0.4.2-macos-arm64.tar.gz"
      sha256 "943ede000d95e0f3eb7503d6e6ccab7f0986bc498bc23eb0893a17c95ac86036"
    end
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/iceblood/releases/download/v0.4.2/iceblood-0.4.2-linux-arm64.tar.gz"
      sha256 "7eecce0cb310c6af7579d013baa5ff1efeba4048e6f5b18e587bc7743d601b8a"
    else
      url "https://github.com/nicosuave/iceblood/releases/download/v0.4.2/iceblood-0.4.2-linux-x86_64.tar.gz"
      sha256 "1022879144cf7767bd29f9e5fb8b193952d5d4943546766024dbd8c4dc50d470"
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
