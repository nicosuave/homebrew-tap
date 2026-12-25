class Comradex < Formula
  desc "Sticky account-pool router for native Codex traffic"
  homepage "https://github.com/nicosuave/comradex"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.21.1/comradex-0.21.1-macos-arm64.tar.gz"
      sha256 "404aacda37ce15defd8ae0004e9cc65cbe6c0da9238d8fd4aff5c615b3972b73"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.21.1/comradex-0.21.1-macos-x86_64.tar.gz"
      sha256 "852730219cfabec6ef4f6b4618d3141461ffe1abe90ad27eb81980d81b45abd2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.21.1/comradex-0.21.1-linux-arm64.tar.gz"
      sha256 "cf6d3d10a5fde67e4b90369d6326a6fe7fcd8a32f8061495a0e379a347bbe364"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.21.1/comradex-0.21.1-linux-x86_64.tar.gz"
      sha256 "0f09ef3851899739f2f8feea9427558b11b718876477ecbbe13a1e5263250970"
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
