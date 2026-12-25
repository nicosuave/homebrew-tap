cask "iceblood-notebook" do
  version "0.1.3"
  sha256 "d55728c8349585bb7aed598d09bc08a8b58fedfcdf670c931a89f0d60cb82fe0"

  url "https://github.com/nicosuave/iceblood/releases/download/v#{version}/iceblood-notebook-#{version}-macos-arm64.zip"
  name "Iceblood Notebook"
  desc "SQL notebook for Apache Iceberg tables"
  homepage "https://github.com/nicosuave/iceblood"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Iceblood Notebook.app"

  zap trash: "~/.iceblood/notebook.settings"
end
