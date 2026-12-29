class Comradex < Formula
  desc "Sticky account-pool router for native Codex traffic"
  homepage "https://github.com/nicosuave/comradex"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.24.0/comradex-0.24.0-macos-arm64.tar.gz"
      sha256 "29e640ef46b26b45ecc2d501b8bfdd68be8191c7901a8840130a21ef3a588624"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.24.0/comradex-0.24.0-macos-x86_64.tar.gz"
      sha256 "08a6dc80c8945dbaeb63d1e5fbd386b9cb67f6156a42b217c030a9d36d2e544f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.24.0/comradex-0.24.0-linux-arm64.tar.gz"
      sha256 "4be571fd45567611a58ab5e15fd62a2ee928892eaefd0d7a746d8e2339112ce5"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.24.0/comradex-0.24.0-linux-x86_64.tar.gz"
      sha256 "4a1a092508b9be689ab561de8443abbf5df7ad279d4792b2a24588f8809db2d2"
    end
  end

  def install
    bin.install "comradex"
  end

  def caveats
    <<~EOS
      Create a configuration before starting Comradex:
        comradex init
    EOS
  end

  test do
    assert_match "comradex", shell_output("#{bin}/comradex --version")
  end
end
