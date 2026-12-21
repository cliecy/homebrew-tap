cask "marginalia" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.5"
  sha256 arm:   "a9368790e74dc40dad7350b2e7f14c00b2bb9cff0247cf28fe5eb0ca9c8fc3b1",
         intel: "efcbfc51060dd98012bcdf818234cd7e5955ec9ca3e73c79bdc6171eba0581f5"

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
