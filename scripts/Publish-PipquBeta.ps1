#Requires -Version 7.0
<#
.SYNOPSIS
  Preflight Pipqu Windows beta packages locally. -Publish explicitly uploads to the official repo.
.DESCRIPTION
  Use -ReleaseNotes with a public Markdown changelog when publishing. Does not rebuild, sign,
  overwrite prior releases, publish source, install software or modify the landing page.
  A failed remote verification deliberately leaves an unpublished draft for manual recovery.
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)][ValidatePattern('^(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)$')][string]$Version,
    [Parameter(Mandatory)][string]$Dist,
    [string]$ReleaseNotes,
    [switch]$Publish
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$owner='Hieu-nguyen-lhu'
$repo="$owner/pipqu-downloads"
$tag="v$Version"
$prefix="Pipqu-$Version"
$distPath=(Resolve-Path -LiteralPath $Dist).Path
$installer=Join-Path $distPath "$prefix-Setup.exe"
$portable=Join-Path $distPath "$prefix-Portable.zip"
$sumsFile=Join-Path $distPath "$prefix-SHA256SUMS.txt"
$exe=Join-Path $distPath "$prefix/Pipqu.exe"
function Assert-OK([bool]$ok,[string]$message) { if(!$ok){ throw $message } }
function Invoke-GhCli([string[]]$Arguments) {
  $out=& $ghExe @Arguments
  if($LASTEXITCODE -ne 0){ throw ('gh command failed: '+($Arguments -join ' ')) }
  return $out
}
function Digest([string]$path) { (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash.ToLowerInvariant() }
foreach($file in @($installer,$portable,$sumsFile,$exe)){
  Assert-OK (Test-Path -LiteralPath $file -PathType Leaf) "Missing file: $file"
}
function Confirm-PublicFeed([string]$Repository,[string]$ExpectedTag,[hashtable]$KnownAssets) {
  $expectedUrl="https://github.com/$Repository/releases/tag/$ExpectedTag"
  $feedUri="https://api.github.com/repos/$Repository/releases?per_page=10"
  $lastIssue='Not yet returned by anonymous feed'
  for($attempt=1;$attempt -le 8;$attempt++){
    try {
      # GET the exact URL read by the application (no auth / temporary bypass query).
      $apiResponse=Invoke-RestMethod -Uri $feedUri -UserAgent 'Pipqu-release-verification' -TimeoutSec 12 -Headers @{'X-GitHub-Api-Version'='2022-11-28'}
      $matchCount=0
      foreach($candidate in $apiResponse){
        if($candidate.tag_name -cne $ExpectedTag){continue}
        $matchCount++
        Assert-OK (!$candidate.draft -and $candidate.prerelease -and $candidate.html_url -ceq $expectedUrl) 'Public release flags or URL mismatch'
        $remoteNames=@{}
        foreach($asset in $candidate.assets){
          Assert-OK ($asset.name -cin $KnownAssets.Keys -and !$remoteNames.ContainsKey($asset.name) -and $asset.digest -ceq $KnownAssets[$asset.name] -and $asset.state -ceq 'uploaded' -and $asset.size -gt 0 -and $asset.browser_download_url -ceq "https://github.com/$Repository/releases/download/$ExpectedTag/$($asset.name)") "Public asset mismatch: $($asset.name)"
          $remoteNames[$asset.name]=$true
        }
        Assert-OK ($remoteNames.Count -eq $KnownAssets.Count) 'Public feed does not yet contain all expected assets'
      }
      Assert-OK ($matchCount -eq 1) 'Expected tagged release not yet uniquely visible on public updater feed'
      return $expectedUrl
    } catch {
      $lastIssue=$_.Exception.Message
      if($attempt -lt 8){Start-Sleep -Seconds 12}
    }
  }
  throw "Release may already be public; do NOT republish. Check $expectedUrl and retry read-only verification. Last check: $lastIssue"
}
$files=@($installer,$portable,$exe)
foreach($path in @($installer,$exe)){
  $p=(Get-Item -LiteralPath $path).VersionInfo
  $numeric="$($p.FileMajorPart).$($p.FileMinorPart).$($p.FileBuildPart)"
  Assert-OK ($p.ProductName -ceq 'Pipqu' -and $numeric -ceq $Version) "PE version/name mismatch: $path"
}
$appInfo=(Get-Item -LiteralPath $exe).VersionInfo
Assert-OK ($appInfo.ProductVersion -ceq "$Version Beta") 'Beta-only publisher: expected a matching Beta executable'
$digests=@{}
foreach($path in $files){ $digests[[IO.Path]::GetFileName($path)]=Digest $path }
$seen=@{}
foreach($line in (Get-Content -LiteralPath $sumsFile)) {
  if($line -notmatch '^([a-fA-F0-9]{64})\s{2}([^/\\]+)$'){throw 'Malformed SHA256SUMS entry'}
  $name=$Matches[2]; $hash=$Matches[1].ToLowerInvariant()
  Assert-OK ($name -cin $digests.Keys -and !$seen.ContainsKey($name) -and $hash -ceq $digests[$name]) "SHA256SUMS mismatch: $name"
  $seen[$name]=$true
}
Assert-OK ($seen.Count -eq 3) 'Expected exactly 3 digest entries (setup, portable, executable)'
# Hash every member in the ZIP against its corresponding file in the staged project package.
$members=@('Pipqu.exe','HuongDan.txt','Privacy.txt','Notices.txt')
$zip=[IO.Compression.ZipFile]::OpenRead($portable)
try {
  Assert-OK ($zip.Entries.Count -eq $members.Count) 'Unexpected files in portable ZIP'
  foreach($m in $members) {
    $entry=@($zip.Entries | Where-Object FullName -CEQ $m)
    Assert-OK ($entry.Count -eq 1 -and $entry[0].Length -gt 0) "Missing/duplicate ZIP member: $m"
    $data=$entry[0].Open()
    try { $hash=[Convert]::ToHexString([Security.Cryptography.SHA256]::HashData($data)).ToLowerInvariant() } finally {$data.Dispose()}
    Assert-OK ($hash -ceq (Digest (Join-Path $distPath "$prefix/$m"))) "ZIP payload mismatch: $m"
  }
} finally { $zip.Dispose() }
$publishFiles=@($installer,$portable,$sumsFile)
$expected=@{}
foreach($f in $publishFiles){ $expected[[IO.Path]::GetFileName($f)]=('sha256:'+(Digest $f)) }
Write-Host "Local checks passed. Target: https://github.com/$repo/releases/tag/$tag (beta)."
if(!$Publish){ Write-Host 'Dry run; no network request or publication.'; return }
Assert-OK (![string]::IsNullOrWhiteSpace($ReleaseNotes)) 'Supply -ReleaseNotes with a reviewed public changelog'
$notes=(Resolve-Path -LiteralPath $ReleaseNotes).Path
Assert-OK ((Get-Item -LiteralPath $notes).Length -gt 0) 'Empty release notes'
$ghExe=(Get-Command 'gh.exe' -CommandType Application -ErrorAction Stop).Source
$who=(Invoke-GhCli -Arguments @('api','user','--jq','.login'))
Assert-OK ($who -ieq $owner) "Wrong signed-in GitHub account; expected $owner"
$info=(Invoke-GhCli -Arguments @('api',"repos/$repo") | ConvertFrom-Json)
Assert-OK ($info.full_name -ceq $repo -and !$info.private -and $info.permissions.push -eq $true) 'Repository mismatch, not public, or insufficient write permission'
# Do not attach to an existing tag (even if it has no release); do not reuse/overwrite drafts.
$refs=@(Invoke-GhCli -Arguments @('api',"repos/$repo/git/matching-refs/tags/$tag",'--jq','.[].ref'))
Assert-OK ("refs/tags/$tag" -cnotin $refs) "Tag $tag already exists; choose a new version"
$releaseTags=@(Invoke-GhCli -Arguments @('api','--paginate',"repos/$repo/releases?per_page=100",'--jq','.[].tag_name'))
foreach($oldTag in $releaseTags){
  Assert-OK ($oldTag -cne $tag) "Release $tag already exists, including drafts"
  if($oldTag -match '^v?(\d+\.\d+\.\d+)(?:-[0-9A-Za-z.-]+)?$'){
    Assert-OK ([version]$Version -gt [version]$Matches[1]) "Beta version must exceed prior release $oldTag"
  }
}
# Separate staging from public visibility; any failure below stops before publication.
Invoke-GhCli -Arguments (@('release','create',$tag,'--repo',$repo,'--draft','--prerelease','--title',"Pipqu $Version Beta",'--notes-file',$notes,'--target',$info.default_branch)+$publishFiles) | Out-Null
$draft=Invoke-GhCli -Arguments @('release','view',$tag,'--repo',$repo,'--json','assets,isDraft,isPrerelease,tagName') | ConvertFrom-Json
Assert-OK ($draft.isDraft -and $draft.isPrerelease -and $draft.tagName -ceq $tag -and $draft.assets.Count -eq 3) 'Draft/asset count mismatch'
foreach($a in $draft.assets){
  Assert-OK (($a.name -cin $expected.Keys) -and $a.digest -ceq $expected[$a.name] -and $a.size -gt 0) "Remote digest mismatch: $($a.name)"
}
Invoke-GhCli -Arguments @('release','edit',$tag,'--repo',$repo,'--draft=false') | Out-Null
# Public release feeds can briefly serve cached content just after publication.
$publishedUrl=Confirm-PublicFeed -Repository $repo -ExpectedTag $tag -KnownAssets $expected
Write-Host "Published and verified: $publishedUrl"

