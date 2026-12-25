cask "memex-app" do
  version "0.43.5"
  sha256 "2a18a05f4048ee7aff9202f9520073453410f5fe89813a0d769b84d926d4a783"

  url "https://github.com/nicosuave/memex/releases/download/v#{version}/memex-app-#{version}-macos-arm64.zip"
  name "Memex"
  desc "Browse and search local agent conversation history"
  homepage "https://github.com/nicosuave/memex"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Memex.app"
end
