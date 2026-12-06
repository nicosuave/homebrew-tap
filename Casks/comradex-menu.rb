cask "comradex-menu" do
  version "0.20.3"
  sha256 "e0e29f1711bef16007d1b60cecdb562efce18feb089d75ae4cfe3c8ad616f463"

  url "https://github.com/nicosuave/comradex/releases/download/v0.20.3/comradex-menu-0.20.3-macos-universal.zip"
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
