cask "iceblood-notebook" do
  version "0.4.2"
  sha256 "16147d90bda7613304fe1dcbb0dedfd5be9ff1eb2ef26a8175d3ddc6df8bddad"

  url "https://github.com/nicosuave/iceblood/releases/download/v#{version}/iceblood-notebook-#{version}-macos-arm64.zip"
  name "Iceblood Notebook"
  desc "SQL notebook for Apache Iceberg tables"
  homepage "https://github.com/nicosuave/iceblood"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Iceblood Notebook.app"

  zap trash: "~/.iceblood/notebook.settings"
end
