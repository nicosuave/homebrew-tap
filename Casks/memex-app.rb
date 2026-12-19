cask "memex-app" do
  version "0.41.0"
  sha256 "abe536ad1891f4a13ba520ad673d8b22ba59ae8d2dfb5d17ac7d73a27cb8cb85"

  url "https://github.com/nicosuave/memex/releases/download/v#{version}/memex-app-#{version}-macos-arm64.zip"
  name "Memex"
  desc "Browse and search local agent conversation history"
  homepage "https://github.com/nicosuave/memex"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Memex.app"
end
