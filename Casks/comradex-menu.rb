cask "comradex-menu" do
  version "0.20.7"
  sha256 "f50c64df4ff4fc5df72ac57a016e9b61a6f3c16c2806dc535de82454fa52fd82"

  url "https://github.com/nicosuave/comradex/releases/download/v0.20.7/comradex-menu-0.20.7-macos-universal.zip"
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
