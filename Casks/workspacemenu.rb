cask "workspacemenu" do
  # Version 3 needs Apple silicon and macOS 15.4. Every other Mac stays on version 2.
  on_arm do
    if MacOS.full_version >= "15.4"
      version "3.0.0"
      sha256 "1444189556f39ff2c604c8214c0f3cadb94a0e01b50626287774c06d763fd8ec"

      url "https://github.com/cliecy/WorkspaceMenu/releases/download/v#{version}/WorkspaceMenu-#{version}-macOS15.4-arm64.zip"

      depends_on macos: :sequoia
    else
      version "2.1.3"
      sha256 "13a240d8584b95dc2b3ddbe6036e7ca17b0472842b43503ccca66e259008584a"

      url "https://github.com/cliecy/WorkspaceMenu/releases/download/v#{version}/WorkspaceMenu-#{version}-macOS-universal.zip"

      depends_on macos: :sonoma
    end
  end
  on_intel do
    version "2.1.3"
    sha256 "13a240d8584b95dc2b3ddbe6036e7ca17b0472842b43503ccca66e259008584a"

    url "https://github.com/cliecy/WorkspaceMenu/releases/download/v#{version}/WorkspaceMenu-#{version}-macOS-universal.zip"

    depends_on macos: :sonoma
  end

  name "WorkspaceMenu"
  desc "Menu bar workspace and window manager with built-in tiling"
  homepage "https://github.com/cliecy/WorkspaceMenu"

  livecheck do
    url :url
    regex(/^v?(#{version.major}(?:\.\d+)+)$/i)
  end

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
