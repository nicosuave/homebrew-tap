cask "iceblood-notebook" do
  version "0.1.4"
  sha256 "8b66289c1a32d242273d3a2c9c86020a6b74d8fb653bae3b8b3544f612908004"

  url "https://github.com/nicosuave/iceblood/releases/download/v#{version}/iceblood-notebook-#{version}-macos-arm64.zip"
  name "Iceblood Notebook"
  desc "SQL notebook for Apache Iceberg tables"
  homepage "https://github.com/nicosuave/iceblood"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Iceblood Notebook.app"

  zap trash: "~/.iceblood/notebook.settings"
end
