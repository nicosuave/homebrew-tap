cask "comradex-menu" do
  version "0.20.0"
  sha256 "3e9e00c378bf60ea961482e4ba38590f9881fecac805f2a8ae9c789b556320a5"

  url "https://github.com/nicosuave/comradex/releases/download/v0.20.0/comradex-menu-0.20.0-macos-universal.zip"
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
