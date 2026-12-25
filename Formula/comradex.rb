class Comradex < Formula
  desc "Sticky account-pool router for native Codex traffic"
  homepage "https://github.com/nicosuave/comradex"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.22.0/comradex-0.22.0-macos-arm64.tar.gz"
      sha256 "371c103a6a9123e59b4c1ab865e1ca668940d2609d1aed9d7b5c679215841700"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.22.0/comradex-0.22.0-macos-x86_64.tar.gz"
      sha256 "827559833e048b9d2e6b3d34a958a54e0e9d7c525f33f3feea848f8944af39e3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.22.0/comradex-0.22.0-linux-arm64.tar.gz"
      sha256 "3edb08562a43bf0e075b2c0c3ef19a3165fe69b128d5227ffc6dd74daedb2428"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.22.0/comradex-0.22.0-linux-x86_64.tar.gz"
      sha256 "704bbba760b9d389f54a195f24ad4a13bc857bf3834da72e6ede8bb88d119923"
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
