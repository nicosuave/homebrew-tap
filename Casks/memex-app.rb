cask "memex-app" do
  version "0.43.4"
  sha256 "4894e04912e2b8deb73821bb33f6892c4e4e524701c1b22eccf2d6c7ee860423"

  url "https://github.com/nicosuave/memex/releases/download/v#{version}/memex-app-#{version}-macos-arm64.zip"
  name "Memex"
  desc "Browse and search local agent conversation history"
  homepage "https://github.com/nicosuave/memex"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Memex.app"
end
