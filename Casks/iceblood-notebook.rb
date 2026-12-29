cask "iceblood-notebook" do
  version "0.4.1"
  sha256 "e2c31fdcbe8a0e9b6c26df6ea7cf24c76950ab3b0c9fbbcddf2c394ea4812d02"

  url "https://github.com/nicosuave/iceblood/releases/download/v#{version}/iceblood-notebook-#{version}-macos-arm64.zip"
  name "Iceblood Notebook"
  desc "SQL notebook for Apache Iceberg tables"
  homepage "https://github.com/nicosuave/iceblood"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Iceblood Notebook.app"

  zap trash: "~/.iceblood/notebook.settings"
end
