cask "memex-app" do
  version "0.43.3"
  sha256 "26ab77525fd0a82fd0199570b3fbd621366d084f6415cbc2d7355940bee79758"

  url "https://github.com/nicosuave/memex/releases/download/v#{version}/memex-app-#{version}-macos-arm64.zip"
  name "Memex"
  desc "Browse and search local agent conversation history"
  homepage "https://github.com/nicosuave/memex"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Memex.app"
end
