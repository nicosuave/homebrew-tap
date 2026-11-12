cask "comradex-menu" do
  version "0.19.6"
  sha256 "a4857a8dd6923262260a0820f4c4be052c73bf80565d3bd417627aefe993c80c"

  url "https://github.com/nicosuave/comradex/releases/download/v0.19.6/comradex-menu-0.19.6-macos-universal.zip"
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
