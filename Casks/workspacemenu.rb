cask "workspacemenu" do
  version "2.1.3"
  sha256 "13a240d8584b95dc2b3ddbe6036e7ca17b0472842b43503ccca66e259008584a"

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
    WorkspaceMenu can stay open during an upgrade: Homebrew quits it and
    opens it again. If Homebrew says it did not quit, quit and reopen it.
  EOS
end
