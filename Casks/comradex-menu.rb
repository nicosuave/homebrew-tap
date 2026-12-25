cask "comradex-menu" do
  version "0.21.0"
  sha256 "73ee6a806a7019f0b1764433f771f78313e688df0fbe7a29ea1e47fb063e9225"

  url "https://github.com/nicosuave/comradex/releases/download/v0.21.0/comradex-menu-0.21.0-macos-universal.zip"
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
