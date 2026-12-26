cask "comradex-menu" do
  version "0.22.1"
  sha256 "9236ab4534b1caa88af7c5555a32df5885a008cfeb5058c3e41adf12c33e3ac7"

  url "https://github.com/nicosuave/comradex/releases/download/v0.22.1/comradex-menu-0.22.1-macos-universal.zip"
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
