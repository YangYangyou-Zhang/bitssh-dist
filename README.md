# bitssh · 下载 / Downloads

**仅 Windows 发布二进制。Linux 客户端继续维护，改为从源码安装。** Windows is the only binary release; Linux users install the client from source.

| 平台 / Platform | 安装 / Install |
| --- | --- |
| Windows 10/11 x64 | [GitHub Release v0.1.0](https://github.com/YangYangyou-Zhang/bitssh-dist/releases/tag/v0.1.0) → `bitssh-win-x64.zip` + `sha256sums.txt`。完整解压运行 `bitssh.exe`；依赖系统 [Evergreen WebView2](https://developer.microsoft.com/microsoft-edge/webview2/)。Extract the entire ZIP, keeping `server/` and the loader DLLs alongside the host. |
| Linux x86_64 / arm64（国内） | 下载 [Gitee 安装脚本](https://gitee.com/zhangyangyangyou/bitssh/raw/main/install-gitee.sh)，查看内容后用普通桌面用户运行 `bash install-gitee.sh`。依赖与使用见[中文说明](https://gitee.com/zhangyangyangyou/bitssh/blob/main/README.zh-CN.md)。 |
| Linux x86_64 / arm64 (international) | Download the [GitHub installer](https://raw.githubusercontent.com/YangYangyou-Zhang/bitssh/main/install-github.sh), inspect it and run `bash install-github.sh` as your desktop user. See the [English guide](https://github.com/YangYangyou-Zhang/bitssh/blob/main/README.en-US.md) for prerequisites and usage. |

本次更新 / This update: Windows 窗口按显示器 DPI 居中；主窗口的「会话」按钮可收放左栏；窄屏 SFTP 工具栏自动换行。Windows now opens centered at the display’s scale. **Sessions** toggles the sidebar, and SFTP controls wrap in narrow windows. [完整更新说明 / Release notes](RELEASE-v0.1.0.md)

Gitee 仅提供源码、国内安装脚本和文档，不设发行版。Gitee provides source, the domestic installer and documentation, not release binaries.

**首次使用 / First connection:** 新建 SSH 或串口会话 → 保存 → 双击连接。首次 SSH 连接先核对主机指纹。Create and save a session, then double-click it. Verify the SSH host fingerprint before trusting it.

**镜像 / Mirror:** [百度网盘](https://pan.baidu.com/s/1m84Fl5vr8ifWX3_YM_AL6A?pwd=yang)，提取码 `yang`。网盘手动维护，无版本管理；以 GitHub Releases 为准。The mirror is maintained manually and is not versioned.

**维护 / Publishing:** 核对已验收的 Windows ZIP，更新对应的 `RELEASE-<tag>.md`，再运行 `./publish_release.ps1 -Repo YangYangyou-Zhang/bitssh-dist`（需已登录 `gh`）。脚本读取同一份中英说明，只上传 Windows ZIP 和 SHA-256；不要把二进制提交到 Git。Update the matching bilingual release notes before publishing the verified ZIP. The script uses those notes for GitHub and uploads only the ZIP and checksum.
