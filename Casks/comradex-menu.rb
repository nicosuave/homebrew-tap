cask "comradex-menu" do
  version "0.20.6"
  sha256 "3275fa7484e85a0a67d38a2b39c296e48f3ad6a584b902e471d190354daa1646"

  url "https://github.com/nicosuave/comradex/releases/download/v0.20.6/comradex-menu-0.20.6-macos-universal.zip"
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
