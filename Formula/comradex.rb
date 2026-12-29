class Comradex < Formula
  desc "Sticky account-pool router for native Codex traffic"
  homepage "https://github.com/nicosuave/comradex"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.25.0/comradex-0.25.0-macos-arm64.tar.gz"
      sha256 "7cc591d01e7c5fc9978b9207f1f8077b1652564a61d781ee34fd74920524080d"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.25.0/comradex-0.25.0-macos-x86_64.tar.gz"
      sha256 "0b22829c9f2d89761e6f32efc0c53d882e1b0607eea8dde4e700114950532aa2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicosuave/comradex/releases/download/v0.25.0/comradex-0.25.0-linux-arm64.tar.gz"
      sha256 "54d98604670e996131253f44b1c25231ffdd63e280212846882e29d09e237c75"
    else
      url "https://github.com/nicosuave/comradex/releases/download/v0.25.0/comradex-0.25.0-linux-x86_64.tar.gz"
      sha256 "d5e0689eec33cecb8b6e4febbaf75d3edc2cb47c9d06b01ddf4ce423ff84f850"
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
