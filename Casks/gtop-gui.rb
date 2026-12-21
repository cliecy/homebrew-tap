cask "gtop-gui" do
  version "1.1.1"
  sha256 "8df9125e872675a1308a812d84fadbb367e5a2d6a2d1d265858a855c23e8f80a"

  url "https://github.com/cliecy/gtop-gui/releases/download/v#{version}/GTop-#{version}.dmg"
  name "GTop"
  desc "Native GPU and Slurm monitor for remote hosts over SSH"
  homepage "https://github.com/cliecy/gtop-gui"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "GTop.app"

  uninstall quit: "com.cliecy.gtop"

  caveats <<~EOS
    The upstream 1.1.1 disk image contains GTop.app reporting version 1.1.0.
  EOS
end
