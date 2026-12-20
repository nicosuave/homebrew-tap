cask "comradex-menu" do
  version "0.20.13"
  sha256 "f22297c00707ec5d6c77c6a592501db26c4c70c1cfb403f60462b57a52c5555f"

  url "https://github.com/nicosuave/comradex/releases/download/v0.20.13/comradex-menu-0.20.13-macos-universal.zip"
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
