cask "monitorblock" do
  version "2.0.0"
  sha256 "517ab3cce10f0ca98e1d6a2a85863582fff3076e0be17798c3841b3e59f8e4b0"

  url "https://github.com/cliecy/monitor_block/releases/download/v#{version}/MonitorBlock-macos-arm64.zip"
  name "MonitorBlock"
  desc "Menu bar utility to enable, disable and arrange displays"
  homepage "https://github.com/cliecy/monitor_block"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "MonitorBlock.app"

  uninstall quit: "local.cliecy.MonitorBlock"
end
