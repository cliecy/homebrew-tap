cask "marginalia" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.7"
  sha256 arm:   "cdd2c75065eff88c9b4eaa6b0668de9c6bf7d152293c961f6218173afd8d9aa0",
         intel: "7e4c8a1d718968615de80d7a0ece6baa5a60e6b437497ecfa5690520ddfc543e"

  url "https://github.com/cliecy/Marginalia/releases/download/v#{version}/marginalia-#{version}-#{arch}.dmg"
  name "Marginalia"
  name "拾页"
  desc "Local knowledge base for turning AI conversations into Markdown notes"
  homepage "https://github.com/cliecy/Marginalia"

  depends_on macos: :ventura

  app "Marginalia.app"

  uninstall quit: "com.cliecy.marginalia"
end
