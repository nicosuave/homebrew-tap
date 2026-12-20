cask "comradex-menu" do
  version "0.20.16"
  sha256 "37d21e6f71079eec6203b116006e51edacf1f568fa32d24389b19254576fcefa"

  url "https://github.com/nicosuave/comradex/releases/download/v0.20.16/comradex-menu-0.20.16-macos-universal.zip"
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
