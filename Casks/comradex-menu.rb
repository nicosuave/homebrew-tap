cask "comradex-menu" do
  version "0.22.2"
  sha256 "12438c43fac8420cbbae50aa62c780173315ccbabece09a3b48ca7c844149dd3"

  url "https://github.com/nicosuave/comradex/releases/download/v0.22.2/comradex-menu-0.22.2-macos-universal.zip"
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
