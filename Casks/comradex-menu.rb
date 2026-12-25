cask "comradex-menu" do
  version "0.22.0"
  sha256 "57a33a3d3c0d4f15efe177498c181c168d5c6abe3cefa625e094167a94f78a71"

  url "https://github.com/nicosuave/comradex/releases/download/v0.22.0/comradex-menu-0.22.0-macos-universal.zip"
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
