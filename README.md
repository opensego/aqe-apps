# AQE apps

AQE 客户端安装包的发布页。请从 **https://aqemx.com/download** 下载（会按你的系统推荐安装包），或本仓库的 [Releases](../../releases/latest)。

Downloads for the AQE apps (main site aqemx.com; aqe.mx redirects there). Get them at **https://aqemx.com/download** or from [Releases](../../releases/latest).

| 平台 Platform | 安装包 Package |
|---|---|
| Windows 10 / 11（64 位） | `AQE_<版本>_x64-setup.exe` |
| macOS 11+（Apple 芯片与 Intel） | `AQE_<版本>_universal.dmg` |
| Linux（64 位） | `.deb`（Ubuntu / Debian）、`.rpm`（Fedora / openSUSE）、`.AppImage` |
| iPhone / iPad | Safari 打开 aqemx.com →「分享」→「添加到主屏幕」 |
| 安卓 Android | 完整版 `AQE-android-<版本>.apk`（发布在 `android-v<版本>`，例如 [android-v1.0.0](../../releases/tag/android-v1.0.0)），页面和功能与网页版一样；装过测试版（0.1 / 0.2）的先卸载。Full version, same features as the website; uninstall an earlier test build first. |

每个版本附 `SHA256SUMS`：`sha256sum -c SHA256SUMS --ignore-missing`。
测试版暂未做代码签名 / 苹果公证：Windows「更多信息 → 仍要运行」；macOS「系统设置 → 隐私与安全性 → 仍要打开」。
只从 aqemx.com 下载页或本页下载；AQE 不会通过邮件、短信或聊天发送安装包。

本仓库只发布安装包，不含源代码。© 2026 AQE. All rights reserved.


## 版本表 / Version table
`versions.json`：各端客户端读取，用于热升级提示（min = 必须更新，latest = 提醒更新）。电脑客户端的自动升级清单在 `desktop/latest.json`（随带升级器的新版发布后加入）。
