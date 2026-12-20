cask "comradex-menu" do
  version "0.20.10"
  sha256 "34a0eaf1ad42b437cc3af51e3e5ec2e561138300f629dbd8eb4d58328056f0c5"

  url "https://github.com/nicosuave/comradex/releases/download/v0.20.10/comradex-menu-0.20.10-macos-universal.zip"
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
