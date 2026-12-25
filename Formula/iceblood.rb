class Iceblood < Formula
  desc "Analytical SQL query engine for Apache Iceberg tables"
  homepage "https://iceblood.org"
  version "0.1.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nicosuave/iceblood/releases/download/v0.1.4/iceblood-0.1.4-macos-arm64.tar.gz"
      sha256 "22907dd9e5f82a0c1c483226155ca3e130763a798d6bd3b991b2a3c17de42378"
    end
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/iceblood/releases/download/v0.1.4/iceblood-0.1.4-linux-arm64.tar.gz"
      sha256 "2750cd7fdddddad984d361d2d573b843c8ec99786d53b4ee30df22a16bf7aeb2"
    else
      url "https://github.com/nicosuave/iceblood/releases/download/v0.1.4/iceblood-0.1.4-linux-x86_64.tar.gz"
      sha256 "92754ef65ee8e275c6961f603613fd341a88b8d5e2a504a99a63fb48981abdaf"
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
