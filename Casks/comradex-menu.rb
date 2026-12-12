cask "comradex-menu" do
  version "0.20.4"
  sha256 "87e3c9b348117409174091092c4eee7b8f6f32586251611114c27e260c44aab8"

  url "https://github.com/nicosuave/comradex/releases/download/v0.20.4/comradex-menu-0.20.4-macos-universal.zip"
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
