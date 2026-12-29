cask "comradex-menu" do
  version "0.24.0"
  sha256 "55ff8c4132534e2e0d51431a4143c5a0c363dfd794c884348402e3d3a2c6bde5"

  url "https://github.com/nicosuave/comradex/releases/download/v0.24.0/comradex-menu-0.24.0-macos-universal.zip"
  name "Comradex Menu"
  desc "Menu bar companion for the Comradex account router"
  homepage "https://github.com/nicosuave/comradex"

  depends_on macos: ">= :sonoma"

  app "ComradexMenu.app"

  caveats <<~EOS
    Comradex Menu connects to the daemon installed by the Comradex formula:
      brew install nicosuave/tap/comradex
  EOS
end
