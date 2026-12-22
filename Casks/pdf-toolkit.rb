cask "pdf-toolkit" do
  arch arm: "aarch64", intel: "x64"

  version "1.2.4"
  sha256 arm:   "8b6e30fcb46c20a6ff9571ecb1134e2658b0f599514b49722e05d6f7792ce30f",
         intel: "fe874b548bf22555a5643ad2fbb318802362d5eca069f80274689cfbc8d270a3"

  url "https://github.com/cliecy/PDF_Processing_Rust/releases/download/app-v#{version}/PDF.Toolkit_#{version}_#{arch}.dmg"
  name "PDF Toolkit"
  desc "Tools to merge, split, rotate and reorganize PDF documents"
  homepage "https://github.com/cliecy/PDF_Processing_Rust"

  depends_on :macos

  app "PDF Toolkit.app"

  uninstall quit: "com.pdftoolkit.app"
end
