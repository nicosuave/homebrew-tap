class Comradex < Formula
  desc "Sticky account-pool router for native Codex traffic"
  homepage "https://github.com/nicosuave/comradex"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.7/comradex-0.20.7-macos-arm64.tar.gz"
      sha256 "a9cdc157f835f8f534304511f643be51489da9c3695f9060d0246676d4f220b2"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.7/comradex-0.20.7-macos-x86_64.tar.gz"
      sha256 "e7c3ed3d2cfb197b042aa7161f7d4029a905324cc2f2c791a6a3531bb7314e27"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.7/comradex-0.20.7-linux-arm64.tar.gz"
      sha256 "0e0618bf4b0c8d4e5ccf0265778551fa91f662343fc7ffe4056f372afdbd3444"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.20.7/comradex-0.20.7-linux-x86_64.tar.gz"
      sha256 "8bb52593287cf70cb7143b937b64d5ddf9db80f9403c5b06fc0cf8431903515a"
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
