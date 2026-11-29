cask "memex-app" do
  version "0.35.0"
  sha256 "b8acf8c80c81b449be14a2076f36d2b070534a0cfdb6054e611137a21f7b447f"

  url "https://github.com/nicosuave/memex/releases/download/v#{version}/memex-app-#{version}-macos-arm64.zip"
  name "Memex"
  desc "Browse and search local agent conversation history"
  homepage "https://github.com/nicosuave/memex"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Memex.app"
end
