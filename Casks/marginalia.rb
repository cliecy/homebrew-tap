cask "marginalia" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.6"
  sha256 arm:   "3a694208828f25623ae947e4c4464d171eac7844e4cf7fa5b4172ecbde9543b0",
         intel: "330c3a9f3360db59bd6470f5e29069a2f8bbf143122a461ac19c36b82c73a99e"

  url "https://github.com/cliecy/Marginalia/releases/download/v#{version}/marginalia-#{version}-#{arch}.dmg"
  name "Marginalia"
  name "拾页"
  desc "Local knowledge base for turning AI conversations into Markdown notes"
  homepage "https://github.com/cliecy/Marginalia"

  # Both 0.2.5 executables require macOS 13 despite Info.plist declaring 12.
  depends_on macos: :ventura

  app "Marginalia.app"

  uninstall quit: "com.cliecy.marginalia"
end
