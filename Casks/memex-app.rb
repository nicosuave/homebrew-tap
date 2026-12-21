cask "memex-app" do
  version "0.41.1"
  sha256 "485a8baf9a0dbb59d69d207be75d9635c97d711ecdaccc0beb5d60a04f459ada"

  url "https://github.com/nicosuave/memex/releases/download/v#{version}/memex-app-#{version}-macos-arm64.zip"
  name "Memex"
  desc "Browse and search local agent conversation history"
  homepage "https://github.com/nicosuave/memex"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Memex.app"
end
