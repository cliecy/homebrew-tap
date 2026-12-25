cask "marginalia" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.2"
  sha256 arm:   "ef43b13440ba17b204fc4980441874ba7d51af8b9289bb1ccb706c77c59d783e",
         intel: "b8bc80c84f968b350b21a1bf967d537e0c4c7b2d1f68df7a1367ac95629e01fb"

  url "https://github.com/cliecy/Marginalia/releases/download/v#{version}/marginalia-#{version}-#{arch}.dmg"
  name "Marginalia"
  name "拾页"
  desc "Local knowledge base for turning AI conversations into Markdown notes"
  homepage "https://github.com/cliecy/Marginalia"

  depends_on macos: :ventura

  app "Marginalia.app"

  uninstall quit: "com.cliecy.marginalia"
end
