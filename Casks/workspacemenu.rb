cask "workspacemenu" do
  version "1.3.3"
  sha256 "8fbaab1f58bdece5f0f9fef2ebce5fc006c68210a6b671f5cc9cde3f4b146733"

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
