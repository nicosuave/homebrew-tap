cask "memex-app" do
  version "0.43.1"
  sha256 "d51d17488e3a52649ecec47cfd2c49ad003c2693792a0854122afba395b6c3b3"

  url "https://github.com/nicosuave/memex/releases/download/v#{version}/memex-app-#{version}-macos-arm64.zip"
  name "Memex"
  desc "Browse and search local agent conversation history"
  homepage "https://github.com/nicosuave/memex"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Memex.app"
end
