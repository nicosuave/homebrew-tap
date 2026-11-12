cask "comradex-menu" do
  version "0.19.5"
  sha256 "85c9dc5f5d827714a4941d12afeeaa3a97ba1c0ec73b0d537592841ef69b631b"

  url "https://github.com/nicosuave/comradex/releases/download/v0.19.5/comradex-menu-0.19.5-macos-universal.zip"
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
