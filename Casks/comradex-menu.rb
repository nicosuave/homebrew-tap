cask "comradex-menu" do
  version "0.20.17"
  sha256 "717e99d813d70df3b9b1cf01bdd3f5241b31cd4993f754c07fc3df4313100b10"

  url "https://github.com/nicosuave/comradex/releases/download/v0.20.17/comradex-menu-0.20.17-macos-universal.zip"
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
