cask "monitorblock" do
  version "1.5.4"
  sha256 "654646e4cdc9ad510c1908378655438d96eac32313677cef24ac45c8179ceaaa"

  url "https://github.com/cliecy/monitor_block/releases/download/v#{version}/MonitorBlock-macos-arm64.zip"
  name "MonitorBlock"
  desc "Menu bar utility to enable, disable and arrange displays"
  homepage "https://github.com/cliecy/monitor_block"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "MonitorBlock.app"

  uninstall quit: "local.cliecy.MonitorBlock"
end
