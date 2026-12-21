cask "monitorblock" do
  version "1.5.5"
  sha256 "bd8f32121c6086d05b35081844e215235f0dff04aeb844322f8962d9f9b03527"

  url "https://github.com/cliecy/monitor_block/releases/download/v#{version}/MonitorBlock-macos-arm64.zip"
  name "MonitorBlock"
  desc "Menu bar utility to enable, disable and arrange displays"
  homepage "https://github.com/cliecy/monitor_block"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "MonitorBlock.app"

  uninstall quit: "local.cliecy.MonitorBlock"
end
