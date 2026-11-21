cask "memex-app" do
  version "0.34.1"
  sha256 "2479edc16f2040c41b852485caa6ce25279c5d32be5d0b91d55f805a63d50276"

  url "https://github.com/nicosuave/memex/releases/download/v#{version}/memex-app-#{version}-macos-arm64.zip"
  name "Memex"
  desc "Browse and search local agent conversation history"
  homepage "https://github.com/nicosuave/memex"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Memex.app"
end
