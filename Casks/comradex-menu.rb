cask "comradex-menu" do
  version "0.20.14"
  sha256 "a720b0ba62a74f53747241d15733f1f51d36d02bde1b42e1c80c73a88c28b156"

  url "https://github.com/nicosuave/comradex/releases/download/v0.20.14/comradex-menu-0.20.14-macos-universal.zip"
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
