cask "workspacemenu" do
  version "2.1.2"
  sha256 "46354a796b89cdb2b2e4889d60c5ff06d03ec594071d90f5ffadba5d6aae45f9"

  url "https://github.com/cliecy/WorkspaceMenu/releases/download/v#{version}/WorkspaceMenu-#{version}-macOS-universal.zip"
  name "WorkspaceMenu"
  desc "Menu bar workspace and window manager with built-in tiling"
  homepage "https://github.com/cliecy/WorkspaceMenu"

  livecheck do
    url :url
    regex(/^v?(#{version.major}(?:\.\d+)+)$/i)
  end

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
