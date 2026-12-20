cask "comradex-menu" do
  version "0.20.11"
  sha256 "4ec55979950d5d458f74bf8883aafae222daf322dc0fcf52df4c7909ded5aeeb"

  url "https://github.com/nicosuave/comradex/releases/download/v0.20.11/comradex-menu-0.20.11-macos-universal.zip"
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
