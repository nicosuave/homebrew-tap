cask "memex-app" do
  version "0.40.0"
  sha256 "a8e5850f15b28b91e03d1ef193049d39982bd664a3fc75939475c757c2ced275"

  url "https://github.com/nicosuave/memex/releases/download/v#{version}/memex-app-#{version}-macos-arm64.zip"
  name "Memex"
  desc "Browse and search local agent conversation history"
  homepage "https://github.com/nicosuave/memex"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Memex.app"
end
