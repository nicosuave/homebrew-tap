cask "comradex-menu" do
  version "0.20.12"
  sha256 "8bf73ad6beb94e7130afa4d7ff50ae0e0b89b1cc116fd71cff7256abeafdc20e"

  url "https://github.com/nicosuave/comradex/releases/download/v0.20.12/comradex-menu-0.20.12-macos-universal.zip"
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
