cask "memex-app" do
  version "0.34.0"
  sha256 "fe46bf59bbe4557e9a8bce410a77279455267d630f70a155ea1f005232f3fc26"

  url "https://github.com/nicosuave/memex/releases/download/v#{version}/memex-app-#{version}-macos-arm64.zip"
  name "Memex"
  desc "Browse and search local agent conversation history"
  homepage "https://github.com/nicosuave/memex"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Memex.app"
end
