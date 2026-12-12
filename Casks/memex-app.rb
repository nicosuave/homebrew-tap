cask "memex-app" do
  version "0.39.0"
  sha256 "eba18b0581c35c86d6086fe3c73e341475b16da2a4316a5f25fcf1c751ee642c"

  url "https://github.com/nicosuave/memex/releases/download/v#{version}/memex-app-#{version}-macos-arm64.zip"
  name "Memex"
  desc "Browse and search local agent conversation history"
  homepage "https://github.com/nicosuave/memex"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Memex.app"
end
