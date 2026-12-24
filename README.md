# cliecy/homebrew-tap

Install Cliecy’s macOS apps and terminal tools with Homebrew. Copy the command for the package you want. Homebrew adds the tap on first use.

用 Homebrew 安装桌面应用和命令行工具。复制对应的一条命令即可，首次安装时 Homebrew 会添加这个 Tap。

## Mac apps · 桌面应用

| Application | Install · 安装 | Compatibility · 兼容性 |
| --- | --- | --- |
| [PDF Toolkit](https://github.com/cliecy/PDF_Processing_Rust) · PDF 编辑 | `brew install --cask cliecy/tap/pdf-toolkit` | Apple silicon + Intel |
| [MonitorBlock](https://github.com/cliecy/monitor_block) · 显示器管理 | `brew install --cask cliecy/tap/monitorblock` | Apple silicon · macOS 13+ |
| [GTop GUI](https://github.com/cliecy/gtop-gui) · GPU 与 Slurm 监控 | `brew install --cask cliecy/tap/gtop-gui` | Apple silicon · macOS 14+ |
| [Marginalia 拾页](https://github.com/cliecy/Marginalia) · AI 对话笔记 | `brew install --cask cliecy/tap/marginalia` | Apple silicon + Intel · macOS 13+ |
| [WorkspaceMenu](https://github.com/cliecy/WorkspaceMenu) · 工作区管理 | `brew install --cask cliecy/tap/workspacemenu` | Apple silicon + Intel · macOS 14+ |
| [Proxytop](https://github.com/cliecy/proxytop) · 菜单栏网络监控 | `brew install --cask cliecy/tap/proxytop-app` | Apple silicon · macOS 14+ |

The GTop GUI and terminal versions can coexist.

GTop 图形版和终端版可以同时安装。

## Terminal tools · 命令行工具

| Tool | Install · 安装 | Run · 运行 |
| --- | --- | --- |
| [GTop TUI](https://github.com/cliecy/gtop-tui) · GPU 与 Slurm 监控 | `brew install cliecy/tap/gtop-tui` | `gtop-tui` |
| [Proxytop](https://github.com/cliecy/proxytop) · Apple silicon Mac | `brew install cliecy/tap/proxytop` | `proxytop` |
| [CC Switch UI](https://github.com/cliecy/cc-switch-ui) · 本地管理界面 | `brew install cliecy/tap/cc-switch-ui` | `cc-switch-ui` |

## First launch · 首次打开

If Homebrew asks for trust, inspect the [cask](Casks) or [formula](Formula) first. You can limit trust to one package, for example `brew trust --cask cliecy/tap/workspacemenu`. Homebrew verifies the download checksum. For unnotarized apps, follow [Apple’s first-launch instructions](https://support.apple.com/en-us/102445) only if you trust the source. See the [WorkspaceMenu Accessibility guide](https://github.com/cliecy/WorkspaceMenu#install).

如果 Homebrew 提示需要信任，请先检查对应的安装脚本，可以只信任所选软件。Homebrew 会自动核对下载校验值。若 macOS 无法验证开发者，请确认来源可信后再按 [Apple 官方说明](https://support.apple.com/zh-cn/102445)操作。窗口管理权限详见 [WorkspaceMenu 安装指南](https://github.com/cliecy/WorkspaceMenu/blob/main/README.zh-CN.md#安装)。

## Updates · 升级

Quit the app first. Replace the package name below to update another tool.
升级前先退出应用。按需替换下面示例里的软件名。

```sh
brew update
brew upgrade --cask cliecy/tap/pdf-toolkit
brew upgrade cliecy/tap/gtop-tui
```

## Maintenance

Use versioned upstream releases and verify every architecture’s checksum. Submit changes by pull request. CI audits the packages, tests each formula and verifies the installed Mac apps without opening them. Keep SSH configurations, notes and workspace settings intact.

After a stable WorkspaceMenu release, run `ruby scripts/update-workspacemenu.rb`. It checks the published SHA-256 before updating the cask. It takes the newest stable release with the same first number, so a cask with versions 2 and 3 gets both updated, and version 3 never replaces version 2. The tap has no scheduled updater.
