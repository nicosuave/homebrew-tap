cask "comradex-menu" do
  version "0.20.5"
  sha256 "9f101b27c29f129108b04d488aabcfc40df3f5fc9798b59acba3c79ca48828db"

  url "https://github.com/nicosuave/comradex/releases/download/v0.20.5/comradex-menu-0.20.5-macos-universal.zip"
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
