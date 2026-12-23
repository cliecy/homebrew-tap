cask "pdf-toolkit" do
  arch arm: "aarch64", intel: "x64"

  version "2.0.0"
  sha256 arm:   "e39528f408a87f32aa9a5a060a347fb68af9e43459668a29bbd90407343ed8bd",
         intel: "66aa8dae1c45ce6a56941e38de1efd5eabef81e5326eb5aca32818c55314d14e"

  url "https://github.com/cliecy/PDF_Processing_Rust/releases/download/app-v#{version}/PDF.Toolkit_#{version}_#{arch}.dmg"
  name "PDF Toolkit"
  desc "Tools to merge, split, rotate and reorganize PDF documents"
  homepage "https://github.com/cliecy/PDF_Processing_Rust"

  depends_on :macos

  app "PDF Toolkit.app"

  uninstall quit: "com.pdftoolkit.app"
end
