## 中文 · Windows 窗口与会话栏更新

- Windows 主窗口在鼠标所在显示器居中打开，分离终端在主窗口所在显示器居中。初始大小随 DPI 等比调整，避开任务栏。
- 主窗口每次启动默认展开左侧会话栏。点击顶部「会话」即可收起或恢复；搜索条件、已打开的终端和连接均保留。
- 窄窗口下，顶部工具栏和 SFTP 操作按钮会换行，上传菜单不再被面板右侧裁掉。

**Windows 10/11 x64**：这是原标签 **v0.1.0** 的更新包。重新下载 `bitssh-win-x64.zip` 和 `sha256sums.txt`，核对后完整解压。运行 `bitssh.exe`，保留同目录的 `bitssh.exe.config`、DLL 和 `server/`。使用系统 [WebView2 Evergreen 运行时](https://developer.microsoft.com/microsoft-edge/webview2/)，不需要另装 Python 或 Node。

**Linux x86_64 / arm64**：仅从源码安装。国内用 [Gitee 安装脚本](https://gitee.com/zhangyangyangyou/bitssh/raw/main/install-gitee.sh)，参阅[安装与使用](https://gitee.com/zhangyangyangyou/bitssh/blob/main/README.zh-CN.md)。Gitee 不设发行版。

## English · Window layout and session sidebar

- The Windows main window opens centered on the display under the pointer; detached terminals open centered on the main window’s display. Initial dimensions scale proportionally with the display DPI and fit inside the working area.
- The session sidebar starts open. Click **Sessions** in the toolbar to hide or restore it without clearing the filter, closing terminals or disconnecting sessions.
- The toolbar and SFTP actions wrap in narrow windows, and the upload menu stays inside the pane.

**Windows 10/11 x64**: this refresh keeps the **v0.1.0** tag. Download `bitssh-win-x64.zip` and `sha256sums.txt` again, verify the checksum, then extract the entire ZIP. Run `bitssh.exe` with `bitssh.exe.config`, the DLLs and `server/` beside it. The app uses the system [WebView2 Evergreen Runtime](https://developer.microsoft.com/microsoft-edge/webview2/); it does not require a separate Python or Node installation.

**Linux x86_64 / arm64**: install from source with the [GitHub installer](https://raw.githubusercontent.com/YangYangyou-Zhang/bitssh/main/install-github.sh); see the [English guide](https://github.com/YangYangyou-Zhang/bitssh/blob/main/README.en-US.md). Gitee hosts the source and domestic installation instructions, not releases.

[百度网盘 / Baidu mirror](https://pan.baidu.com/s/1m84Fl5vr8ifWX3_YM_AL6A?pwd=yang) · 提取码 / code: `yang`。网盘手动维护，不作版本管理。The mirror is maintained manually and is not versioned.
