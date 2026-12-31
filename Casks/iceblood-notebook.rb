cask "iceblood-notebook" do
  version "0.5.0"
  sha256 "7406ebedd8c3d93c852ec66a0f7d520cc7e26b8199b7db2a6a5d4d894db059e2"

  url "https://github.com/nicosuave/iceblood/releases/download/v#{version}/iceblood-notebook-#{version}-macos-arm64.zip"
  name "Iceblood Notebook"
  desc "SQL notebook for Apache Iceberg tables"
  homepage "https://github.com/nicosuave/iceblood"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Iceblood Notebook.app"

  zap trash: "~/.iceblood/notebook.settings"
end
