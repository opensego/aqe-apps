# stage/ — 临时暂存（合并前删除，不进 main）

这里只有安装包、校验和、更新说明和发布脚本，**没有任何源代码**（源码只在私有仓库 opensego/aqesi）。
来源：opensego/aqesi main 66e63cb6（PR #3278 版本号；安卓再加 PR 中的只留 ARM 库一行）。Mac 包来自 GitHub 流程运行 51318188394。

| 文件 | 内容 |
|---|---|
| v1.2.0/* | 电脑客户端 1.2.0：Windows exe、Mac dmg、Linux deb/rpm、AppImage（分 3 段，因单个文件超过 GitHub 100 MB 推送上限）、SHA256SUMS |
| android-v1.1.0/* | 安卓完整版 1.1.0 APK（正式 direct 密钥签名，证书 SHA-256 6CF44F25…85DF）、SHA256SUMS |
| notes-*.md | 两个 Release 的说明文字 |
| publish.sh | 发布脚本（在 Ke 的 Mac 上用他登录的 gh 跑） |

## publish.sh 逐行做什么
1. `mktemp -d` 建临时目录，进去。
2. `git clone --depth 1 -b claude/project-thread-6ym7ps` 只读克隆本暂存分支。
3. `cat …part0* > AppImage` 把 3 段拼回 AppImage，删掉分段。
4. `shasum -a 256 -c SHA256SUMS` 两个目录分别校验，任何一个对不上就停止（set -e），不会发布。
5. `gh release create v1.2.0 … --latest` 在 opensego/aqe-apps 建电脑版 Release 并上传 6 个文件。
6. `gh release create android-v1.1.0 … --latest=false` 建安卓 Release 并上传 APK + SHA256SUMS（不抢“最新”标记）。
7. `gh release view` 两次，列出已上传文件和大小。
8. 打印 `PUBLISHED OK`，删除临时目录。

不改任何代码、不推送、不删分支、不碰其他仓库或服务器。
