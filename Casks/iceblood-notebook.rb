cask "iceblood-notebook" do
  version "0.5.1"
  sha256 "e6843e6a2306b67fb8c3cc4ce0e7d41afe2def91532d8f6eaa5c9dc2fdb434d4"

  url "https://github.com/nicosuave/iceblood/releases/download/v#{version}/iceblood-notebook-#{version}-macos-arm64.zip"
  name "Iceblood Notebook"
  desc "SQL notebook for Apache Iceberg tables"
  homepage "https://github.com/nicosuave/iceblood"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Iceblood Notebook.app"

  zap trash: "~/.iceblood/notebook.settings"
end
