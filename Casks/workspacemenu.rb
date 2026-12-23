cask "workspacemenu" do
  version "2.0.0"
  sha256 "14601b71f0b7de5e14416fda955d87996303b88d10a618a67eda9758b01a7d7a"

  url "https://github.com/cliecy/WorkspaceMenu/releases/download/v#{version}/WorkspaceMenu-#{version}-macOS-universal.zip"
  name "WorkspaceMenu"
  desc "Menu bar workspace and window manager with built-in tiling"
  homepage "https://github.com/cliecy/WorkspaceMenu"

  depends_on macos: :sonoma

  app "WorkspaceMenu.app"

  uninstall quit: "local.cliecy.WorkspaceMenu"

  caveats <<~EOS
    WorkspaceMenu is self-signed and has no Apple notarization.
    For built-in window management, enable WorkspaceMenu in
    System Settings > Privacy & Security > Accessibility.
    Quit WorkspaceMenu before upgrading.
  EOS
end
