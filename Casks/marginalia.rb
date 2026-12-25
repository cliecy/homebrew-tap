cask "marginalia" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.1"
  sha256 arm:   "15579f7b380b8457451900a32c800f5f73c6465fccd56bef791158401be75440",
         intel: "de7767c7b1eb3db2e2bea16cd888b51e3fa08d09d896bebfad8491c8e06c39f6"

  url "https://github.com/cliecy/Marginalia/releases/download/v#{version}/marginalia-#{version}-#{arch}.dmg"
  name "Marginalia"
  name "拾页"
  desc "Local knowledge base for turning AI conversations into Markdown notes"
  homepage "https://github.com/cliecy/Marginalia"

  depends_on macos: :ventura

  app "Marginalia.app"

  uninstall quit: "com.cliecy.marginalia"
end
