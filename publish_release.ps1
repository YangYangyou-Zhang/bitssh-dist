param(
    [string]$Repo = 'YangYangyou-Zhang/bitssh-dist',
    [string]$Tag = 'v0.1.0'
)
$ErrorActionPreference = 'Stop'
$OutputEncoding = New-Object Text.UTF8Encoding($false)
$zip = Join-Path $PSScriptRoot 'win\bitssh-win-x64.zip'
if (!(Test-Path -LiteralPath $zip -PathType Leaf)) { throw "Missing Windows build: $zip" }
$notes = Join-Path $PSScriptRoot "RELEASE-$Tag.md"
if (!(Test-Path -LiteralPath $notes -PathType Leaf)) { throw "Missing release notes: $notes" }
$hash = (Get-FileHash -LiteralPath $zip -Algorithm SHA256).Hash.ToLowerInvariant()
$sums = Join-Path $PSScriptRoot 'sha256sums.txt'
[IO.File]::WriteAllText($sums, "$hash  bitssh-win-x64.zip`n", [Text.Encoding]::ASCII)
# Only treat a successful API query with no matching tag as a new release.
$tags = & gh api --paginate "repos/$Repo/releases?per_page=100" --jq '.[].tag_name'
if ($LASTEXITCODE) { throw 'Cannot read releases; no changes made' }
if ($tags -contains $Tag) {
    & gh release upload $Tag $zip $sums --repo $Repo --clobber
    if ($LASTEXITCODE) { throw 'Windows asset upload failed' }
    & gh release edit $Tag --repo $Repo --notes-file $notes
} else {
    & gh release create $Tag $zip $sums --repo $Repo --title "bitssh $Tag" --notes-file $notes
}
if ($LASTEXITCODE) { throw 'Release update failed' }
