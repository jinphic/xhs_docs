param(
  [string]$Query = "",
  [string]$Category = "",
  [switch]$Interactive = $false,
  [switch]$TitleOnly = $false,
  [switch]$List = $false,
  [switch]$Refresh = $false
)

$BaseDir = "C:\Users\jinphic\Desktop\xhs-docs"
$KB = Join-Path $BaseDir "knowledge-base\小红书开放平台"
$SearchIndex = Join-Path $BaseDir "knowledge-base\_search_index.json"

if ($List) {
  Write-Output "=== 文档分类概览 ==="
  $cats = Get-ChildItem -Path $KB -Directory
  $totalCount = 0
  foreach ($c in $cats) {
    $fileCount = @(Get-ChildItem -Path $c.FullName -Recurse -Filter "*.md" | Where-Object { $_.Name -notlike '_' + '*' }).Count
    Write-Output "  $($c.Name): $fileCount 篇"
    $totalCount += $fileCount
  }
  Write-Output "总文档数: $totalCount"
  exit
}

if ($Refresh) {
  Write-Output "正在重建搜索索引..."
  $index = @()
  $files = Get-ChildItem -Path $KB -Recurse -Filter "*.md" | Where-Object { $_.Name -notlike '_' + '*' }
  $count = 0
  foreach ($f in $files) {
    $rel = $f.FullName.Substring($KB.Length).TrimStart("\").Replace("\", "/")
    $raw = Get-Content $f.FullName -Encoding UTF8 -Raw
    $parts = $raw -split "---\r?\n", 3
    $title = ""; $path = ""; $update = ""; $sourceId = ""; $dirId = ""; $body = ""
    if ($parts.Count -ge 3) {
      $yaml = $parts[1]
      $body = $parts[2]
      if ($yaml -match "title:\s*(.*)") { $title = $matches[1].Trim() }
      if ($yaml -match "path:\s*(.*)") { $path = $matches[1].Trim() }
      if ($yaml -match "update_time:\s*(.*)") { $update = $matches[1].Trim() }
      if ($yaml -match "source_id:\s*(.*)") { $sourceId = $matches[1].Trim() }
      if ($yaml -match "directory_id:\s*(.*)") { $dirId = $matches[1].Trim() }
    }
    $abstract = ""
    if ($body) {
      $bodyLines = $body -split "\r?\n"
      foreach ($line in $bodyLines) {
        $t = $line.Trim()
        if ($t -and $t[0] -ne "#" -and $t[0] -ne "-" -and $t[0] -ne ">" -and $t -notmatch "^!\[") {
          if ($t.Length -gt 200) { $t = $t.Substring(0, 200) }
          $abstract = $t
          break
        }
      }
    }
    $category = $rel -replace "/.*", ""
    $index += @{file=$rel; title=$title; path=$path; abstract=$abstract; update_time=$update; source_id=$sourceId; directory_id=$dirId; category=$category}
    $count++
  }
  $obj = @{total=$count; generated=(Get-Date -Format "yyyy-MM-dd HH:mm:ss"); docs=$index}
  $obj | ConvertTo-Json -Depth 2 | Set-Content -Path $SearchIndex -Encoding UTF8
  Write-Output "搜索索引已生成: $count 条记录"
  exit
}

if (-not $Query -and -not $Interactive) {
  Get-Content $PSCommandPath -Encoding UTF8 | Select-String "^#" | Select-Object -First 20 | ForEach-Object { $_ -replace "^#", " " }
  return
}

$rgArgs = @("--no-heading", "--smart-case", "--line-number", "--glob=*.md", "-g", "!CLAUDE.md")
if ($TitleOnly) { $rgArgs += "--max-count=1"; $rgArgs += "-e", "title:.*$Query" }
else { $rgArgs += '--max-count=5'; $rgArgs += $Query }
if ($Category) { $rgArgs += @("-g", "$Category/**") }
$rgArgs += $KB

if ($Interactive) {
  $pageSize = 20
  $allLines = @(& rg @rgArgs)
  $total = $allLines.Count; $page = 0
  while ($page * $pageSize -lt $total) {
    $start = $page * $pageSize
    $end = [Math]::Min($start + $pageSize - 1, $total - 1)
    $batch = $allLines[$start..$end]
    Write-Output "=== 结果 (第$($page+1)页, $total条) ==="
    $batch | ForEach-Object { Write-Output $_ }
    if ($page * $pageSize + $pageSize -ge $total) { break }
    $inp = Read-Host "Enter=下一页 q=退出"
    if ($inp -eq "q") { break }
    $page++
  }
} else { & rg @rgArgs }
