AQE desktop apps / AQE 电脑客户端

- Opens the AQE console (main domain https://aqesi.com) in its own window: same account and pages as the website, updated with it.
  打开即是 AQE 控制台（主域名 https://aqesi.com），与网页版同一账户、同样页面，页面随网站自动更新。
- v1.2.0: new AQE logo; English first (Chinese and other languages still one tap away); Workbench window (on Linux with the local agent that runs "needs my computer" workflows); updates itself from now on (Windows, Linux).
  v1.2.0：新标志；默认英文（中文等语言一键切换）；电脑工作台窗口（Linux 版自带本机代理，可跑「需要开着电脑」的工作流）；从这一版起自动升级（Windows、Linux）。
- v1.1.2: main domain is now aqesi.com (US site aqesi.us also stays in the window); falls back to aqemx.com, then aqe.mx. Earlier versions jumped to the system browser.
  v1.1.2：主域名改为 aqesi.com，窗口内也认美国站 aqesi.us；连不上时依次走 aqemx.com、aqe.mx。以前版本打开后会跳到系统浏览器，请更新。
- v1.1.0: main domain is now aqemx.com; falls back to aqe.mx if aqemx.com does not answer; old addresses still open in the window.
  v1.1.0：主域名改为 aqemx.com；连不上 aqemx.com 时自动改走 aqe.mx（会跳回主站），旧地址 aqe.mx / aqebase.com 仍在窗口内打开。
- Windows: `AQE_*_x64-setup.exe`; macOS: `AQE_*_universal.dmg` (Apple silicon + Intel); Linux: `.deb` / `.rpm` / `.AppImage`.
  Windows：`AQE_*_x64-setup.exe`；macOS：`AQE_*_universal.dmg`（Apple 芯片 + Intel）；Linux：`.deb` / `.rpm` / `.AppImage`。
- Test builds are not code-signed or notarised yet. Windows "Windows protected your PC" → "More info" → "Run anyway";
  macOS, if it cannot be verified on first open → System Settings → Privacy & Security → "Open Anyway".
  测试版暂未做代码签名 / 苹果公证。Windows 若提示「已保护你的电脑」→「更多信息」→「仍要运行」；
  macOS 首次打开若无法验证 →「系统设置 → 隐私与安全性」→「仍要打开」。
- Verify / 校验: `SHA256SUMS`. Download only from https://aqesi.com/?view=download or this page. 只从 https://aqesi.com/?view=download 或本页面下载。
