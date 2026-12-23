cask "marginalia" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.0"
  sha256 arm:   "3b6a45ccf621450e071f38f547d5b61b16b4263946912faea72ee665621f2b05",
         intel: "eddcf726524ac3dc229e2531e5d753a2faf617b0f4c7c10979f56774d012c4f1"

  url "https://github.com/cliecy/Marginalia/releases/download/v#{version}/marginalia-#{version}-#{arch}.dmg"
  name "Marginalia"
  name "拾页"
  desc "Local knowledge base for turning AI conversations into Markdown notes"
  homepage "https://github.com/cliecy/Marginalia"

  depends_on macos: :ventura

  app "Marginalia.app"

  uninstall quit: "com.cliecy.marginalia"
end
