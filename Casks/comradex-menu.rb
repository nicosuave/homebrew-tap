cask "comradex-menu" do
  version "0.20.9"
  sha256 "5e1a68fc2b3aea56f6be2f11bf922b6cb5c8569184eedf89ce678d1408a1f5b3"

  url "https://github.com/nicosuave/comradex/releases/download/v0.20.9/comradex-menu-0.20.9-macos-universal.zip"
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
