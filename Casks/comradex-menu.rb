cask "comradex-menu" do
  version "0.21.1"
  sha256 "70f39de33d6a78d4626786c05aef694d7e7e1b0356ca6479c4d8665a2ff70536"

  url "https://github.com/nicosuave/comradex/releases/download/v0.21.1/comradex-menu-0.21.1-macos-universal.zip"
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
