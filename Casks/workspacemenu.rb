cask "workspacemenu" do
  version "2.0.4"
  sha256 "0a4af1cc9694d7228780a63d885db049a1e8e34afc790e015d57e883d7fe342a"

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
