class Iceblood < Formula
  desc "Analytical SQL query engine for Apache Iceberg tables"
  homepage "https://iceblood.org"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nicosuave/iceblood/releases/download/v0.1.2/iceblood-0.1.2-macos-arm64.tar.gz"
      sha256 "6e97ee15f0e8d31977110b54cc979248ccd9be9719f020c47a1f625b5252c0a4"
    end
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/iceblood/releases/download/v0.1.2/iceblood-0.1.2-linux-arm64.tar.gz"
      sha256 "3c8160ea069ec94615289b2ba613ee7d4a6ef6cefacc48fa6fbc20a5419b0cae"
    else
      url "https://github.com/nicosuave/iceblood/releases/download/v0.1.2/iceblood-0.1.2-linux-x86_64.tar.gz"
      sha256 "07fa0c4cd8971889bfb02733b1f840dc0515ed9fd8a80109a7a7c0ff3735dbf6"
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
