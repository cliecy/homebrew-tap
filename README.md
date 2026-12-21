# cliecy/homebrew-tap

Personal Homebrew formulae and casks for Cliecy's tools.

The `proxytop` formula targets macOS on Apple Silicon (arm64).

## Install

Install an individual formula directly:

```bash
brew install cliecy/tap/proxytop
brew install cliecy/tap/cc-switch-ui
```

Or add the tap first:

```bash
brew tap cliecy/tap
brew install proxytop
```

The Proxytop **menu bar app** is distributed as a cask:

```bash
brew install --cask cliecy/tap/proxytop-app
```

### WorkspaceMenu

Install on macOS 14 or later (Apple silicon or Intel).

```sh
brew install --cask cliecy/tap/workspacemenu
```

If Homebrew asks for trust, review the [cask](Casks/workspacemenu.rb) first. You can limit trust to this one package with `brew trust --cask cliecy/tap/workspacemenu`.

Quit the app before updating with `brew update && brew upgrade --cask cliecy/tap/workspacemenu`.
Homebrew verifies the release ZIP. For the first launch, see the
[installation and Accessibility guide](https://github.com/cliecy/WorkspaceMenu#install)
or [中文安装指南](https://github.com/cliecy/WorkspaceMenu/blob/main/README.zh-CN.md#安装).
The app is self-signed without Apple notarization. Keep your existing AeroSpace configuration.

## Packages

| Formula | Upstream | Description |
| --- | --- | --- |
| `proxytop` | [cliecy/proxytop](https://github.com/cliecy/proxytop) | macOS proxy, VPN, tunnel, and process traffic TUI |
| `cc-switch-ui` | [cliecy/cc-switch-ui](https://github.com/cliecy/cc-switch-ui) | Local Web UI for managing Claude Code and Codex CLI connections |

| Cask | Upstream | Description |
| --- | --- | --- |
| `workspacemenu` | [cliecy/WorkspaceMenu](https://github.com/cliecy/WorkspaceMenu) | Menu bar workspace and window manager |
| `proxytop-app` | [cliecy/proxytop](https://github.com/cliecy/proxytop) | macOS menu bar proxy / VPN / network path inspector |

Formulae and casks use immutable upstream releases and are updated by pull
request. A package is only added after it has a versioned upstream release, a
clean installation path, and a meaningful Homebrew test.

> **Proxytop** requires macOS 14 or newer. For first-launch prompts, see
> [Apple’s instructions](https://support.apple.com/en-us/102445).

## Maintenance

After a stable WorkspaceMenu release, run `ruby scripts/update-workspacemenu.rb`.
It verifies the ZIP against its published checksum. Review the version and SHA-256
change in a pull request. The tap has no scheduled updater.

This is an unofficial tap. Review package changes before trusting the tap as a
whole.
