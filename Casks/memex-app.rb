cask "memex-app" do
  version "0.43.2"
  sha256 "1e12b997cad0739c4943b94c4f988db97d0caeb216e203c0150d324b4b6a64c7"

  url "https://github.com/nicosuave/memex/releases/download/v#{version}/memex-app-#{version}-macos-arm64.zip"
  name "Memex"
  desc "Browse and search local agent conversation history"
  homepage "https://github.com/nicosuave/memex"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Memex.app"
end
