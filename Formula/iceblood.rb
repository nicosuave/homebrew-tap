class Iceblood < Formula
  desc "Analytical SQL query engine for Apache Iceberg tables"
  homepage "https://iceblood.org"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nicosuave/iceblood/releases/download/v0.4.1/iceblood-0.4.1-macos-arm64.tar.gz"
      sha256 "2cf158cc5a432c1481f9ab083f6e6b5d5ae15d9d2aa14a949834f7d2b8de11f6"
    end
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/iceblood/releases/download/v0.4.1/iceblood-0.4.1-linux-arm64.tar.gz"
      sha256 "389f43b4d62bf18a3b055361f860b2e92b050912b7f99c1408704a4e4ac10b6e"
    else
      url "https://github.com/nicosuave/iceblood/releases/download/v0.4.1/iceblood-0.4.1-linux-x86_64.tar.gz"
      sha256 "0483ad68099adab86c2618816097c74b3adcef857b471d69adceefae1eaa07c7"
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
