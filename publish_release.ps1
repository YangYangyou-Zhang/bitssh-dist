param(
    [string]$Repo = 'YangYangyou-Zhang/bitssh-dist',
    [string]$Tag = 'v0.1.0'
)
$ErrorActionPreference = 'Stop'
$OutputEncoding = New-Object Text.UTF8Encoding($false)
$zip = Join-Path $PSScriptRoot 'win\bitssh-win-x64.zip'
if (!(Test-Path -LiteralPath $zip -PathType Leaf)) { throw "Missing Windows build: $zip" }
$hash = (Get-FileHash -LiteralPath $zip -Algorithm SHA256).Hash.ToLowerInvariant()
$sums = Join-Path $PSScriptRoot 'sha256sums.txt'
[IO.File]::WriteAllText($sums, "$hash  bitssh-win-x64.zip`n", [Text.Encoding]::ASCII)
$notes = @'
Windows x64: extract the complete bitssh-win-x64.zip and launch bitssh.exe. Requires the system Microsoft Edge WebView2 Evergreen Runtime. Verify with sha256sums.txt.

Linux (x86_64 / arm64) is distributed as source, not as executables:
- 国内 / Gitee: [安装脚本](https://gitee.com/zhangyangyangyou/bitssh/raw/main/install-gitee.sh) · [安装与使用](https://gitee.com/zhangyangyangyou/bitssh/blob/main/README.zh-CN.md)
- International / GitHub: [installer](https://raw.githubusercontent.com/YangYangyou-Zhang/bitssh/main/install-github.sh) · [installation and usage](https://github.com/YangYangyou-Zhang/bitssh/blob/main/README.en-US.md)

[百度网盘 / Baidu mirror](https://pan.baidu.com/s/1m84Fl5vr8ifWX3_YM_AL6A?pwd=yang), code `yang` (manually maintained, not versioned).
'@
# Only treat a successful API query with no matching tag as a new release.
$tags = & gh api --paginate "repos/$Repo/releases?per_page=100" --jq '.[].tag_name'
if ($LASTEXITCODE) { throw 'Cannot read releases; no changes made' }
if ($tags -contains $Tag) {
    & gh release upload $Tag $zip $sums --repo $Repo --clobber
    if ($LASTEXITCODE) { throw 'Windows asset upload failed' }
    & gh release edit $Tag --repo $Repo --notes $notes
} else {
    & gh release create $Tag $zip $sums --repo $Repo --title "bitssh $Tag" --notes $notes
}
if ($LASTEXITCODE) { throw 'Release update failed' }
