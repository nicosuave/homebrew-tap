cask "comradex-menu" do
  version "0.19.7"
  sha256 "fa3368bbc395365f1c84f8f8ec1bfe42e3f9fb06ed741e3407642f8f0976a64d"

  url "https://github.com/nicosuave/comradex/releases/download/v0.19.7/comradex-menu-0.19.7-macos-universal.zip"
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
