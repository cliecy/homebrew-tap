cask "gtop-gui" do
  version "2.0.0"
  sha256 "c1c368a7c1ed7cec906fd106006e158592946b733275e95b9422e7815f794723"

  url "https://github.com/cliecy/gtop-gui/releases/download/v#{version}/GTop-#{version}.dmg"
  name "GTop"
  desc "Native GPU and Slurm monitor for remote hosts over SSH"
  homepage "https://github.com/cliecy/gtop-gui"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "GTop.app"

  uninstall quit: "com.cliecy.gtop"
end
