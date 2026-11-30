cask "memex-app" do
  version "0.36.0"
  sha256 "591a87335cac7781a58ec86cd05b178090aa118c2a5d8972371fedbf90a2f5c6"

  url "https://github.com/nicosuave/memex/releases/download/v#{version}/memex-app-#{version}-macos-arm64.zip"
  name "Memex"
  desc "Browse and search local agent conversation history"
  homepage "https://github.com/nicosuave/memex"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Memex.app"
end
