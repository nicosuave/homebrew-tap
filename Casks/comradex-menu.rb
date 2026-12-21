cask "comradex-menu" do
  version "0.20.18"
  sha256 "7821d23debb4344ffa95de3c26b6c1c4830a58e849ffe413701905c5b5efd1b0"

  url "https://github.com/nicosuave/comradex/releases/download/v0.20.18/comradex-menu-0.20.18-macos-universal.zip"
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
