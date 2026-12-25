cask "iceblood-notebook" do
  version "0.1.2"
  sha256 "e5d14dd58d2d35f1e3af04b722289a63d0278310a8b591e12aa5d527b98ac5e5"

  url "https://github.com/nicosuave/iceblood/releases/download/v#{version}/iceblood-notebook-#{version}-macos-arm64.zip"
  name "Iceblood Notebook"
  desc "SQL notebook for Apache Iceberg tables"
  homepage "https://github.com/nicosuave/iceblood"

  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "Iceblood Notebook.app"

  zap trash: "~/.iceblood/notebook.settings"
end
