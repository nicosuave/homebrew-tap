cask "comradex-menu" do
  version "0.20.2"
  sha256 "b4bdf1db1ee62f398c8a99d1fbf39c6c4e49821418787d4b875718144b4fde59"

  url "https://github.com/nicosuave/comradex/releases/download/v0.20.2/comradex-menu-0.20.2-macos-universal.zip"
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
