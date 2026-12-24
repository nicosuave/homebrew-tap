cask "memex-app" do
  version "0.43.0"
  sha256 "bacdcb87d1c7fd5600529134047a50b374779cb717346b2816149fc92cf04c1c"

  url "https://github.com/nicosuave/memex/releases/download/v#{version}/memex-app-#{version}-macos-arm64.zip"
  name "Memex"
  desc "Browse and search local agent conversation history"
  homepage "https://github.com/nicosuave/memex"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Memex.app"
end
