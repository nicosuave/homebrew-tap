cask "comradex-menu" do
  version "0.20.1"
  sha256 "7ce2b9c8393e1ddd477b92ad3f92c08f628ae5b3d60b442d210fffc3318088e1"

  url "https://github.com/nicosuave/comradex/releases/download/v0.20.1/comradex-menu-0.20.1-macos-universal.zip"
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
