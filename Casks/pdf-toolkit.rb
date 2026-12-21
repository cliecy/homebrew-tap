cask "pdf-toolkit" do
  arch arm: "aarch64", intel: "x64"

  version "1.2.3"
  sha256 arm:   "a0e040cc2181a109bbbd98748dec9fab9ac9e975c0e6da036a22fdbc4453cfb7",
         intel: "d6338b7a919e390eed89a9d8e6f2098ebf351aa387307623cfb195f45e6a8264"

  url "https://github.com/cliecy/PDF_Processing_Rust/releases/download/app-v#{version}/PDF.Toolkit_#{version}_#{arch}.dmg"
  name "PDF Toolkit"
  desc "Tools to merge, split, rotate and reorganize PDF documents"
  homepage "https://github.com/cliecy/PDF_Processing_Rust"

  depends_on :macos

  app "PDF Toolkit.app"

  uninstall quit: "com.pdftoolkit.app"
end
