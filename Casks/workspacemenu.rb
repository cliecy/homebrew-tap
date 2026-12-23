cask "workspacemenu" do
  version "2.0.2"
  sha256 "fb3e08247bed3014712a183e879bbe538101c5e916f51e045beaf5b49f7fa19e"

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
