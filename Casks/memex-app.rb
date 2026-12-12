cask "memex-app" do
  version "0.38.0"
  sha256 "bde5936e13e7ec5fd2bd18ef65124af694b6fd9664fd8f70280912946cdfbf74"

  url "https://github.com/nicosuave/memex/releases/download/v#{version}/memex-app-#{version}-macos-arm64.zip"
  name "Memex"
  desc "Browse and search local agent conversation history"
  homepage "https://github.com/nicosuave/memex"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Memex.app"
end
