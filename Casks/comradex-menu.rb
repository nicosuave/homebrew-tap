cask "comradex-menu" do
  version "0.20.8"
  sha256 "062a0670a637f1c9c1a96c558468479b79bf955a15ba8b8a0035f7e0c96eadc8"

  url "https://github.com/nicosuave/comradex/releases/download/v0.20.8/comradex-menu-0.20.8-macos-universal.zip"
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
