cask "comradex-menu" do
  version "0.25.0"
  sha256 "7073a3bd7cac5eaafae8faed290b26b9334ba7cfecd0fc54f4dab77cfe59093a"

  url "https://github.com/nicosuave/comradex/releases/download/v0.25.0/comradex-menu-0.25.0-macos-universal.zip"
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
