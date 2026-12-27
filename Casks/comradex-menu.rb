cask "comradex-menu" do
  version "0.23.0"
  sha256 "192b2214cb5669ae8bfa5a5b40dca4d1de8123a89db7dd1ed3f7b933e776346a"

  url "https://github.com/nicosuave/comradex/releases/download/v0.23.0/comradex-menu-0.23.0-macos-universal.zip"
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
