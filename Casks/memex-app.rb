cask "memex-app" do
  version "0.42.0"
  sha256 "564b5d6aae5a1d0a542af34eb8e025f3f55186d767241bed49af054d6995b04d"

  url "https://github.com/nicosuave/memex/releases/download/v#{version}/memex-app-#{version}-macos-arm64.zip"
  name "Memex"
  desc "Browse and search local agent conversation history"
  homepage "https://github.com/nicosuave/memex"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Memex.app"
end
