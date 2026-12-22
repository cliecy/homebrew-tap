cask "gtop-gui" do
  version "1.1.2"
  sha256 "ef1d0865cf56b3491c2bd90eb6543420656b3fae63a645f85462ffc413cd114f"

  url "https://github.com/cliecy/gtop-gui/releases/download/v#{version}/GTop-#{version}.dmg"
  name "GTop"
  desc "Native GPU and Slurm monitor for remote hosts over SSH"
  homepage "https://github.com/cliecy/gtop-gui"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "GTop.app"

  uninstall quit: "com.cliecy.gtop"
end
