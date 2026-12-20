cask "comradex-menu" do
  version "0.20.15"
  sha256 "e8b94cdee62d8629badf66f24760ab265c1dbe1299052bec5b62ffa6067aecc1"

  url "https://github.com/nicosuave/comradex/releases/download/v0.20.15/comradex-menu-0.20.15-macos-universal.zip"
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
