param(
  [string]$OutputDir = "C:\Users\jinphic\Desktop\xhs-docs\knowledge-base"
)
New-Item -ItemType Directory -Path $OutputDir -Force | Out-Null
Write-Output "[1/3] Fetching directory tree..."
try {
  $r = Invoke-WebRequest -Uri "https://miniapp.xiaohongshu.com/rmp/fetch_directory_tree" -Method POST -Body "{}" -ContentType "application/json" -UseBasicParsing -ErrorAction Stop
  $tree = ($r.Content | ConvertFrom-Json).data
  Write-Output "  OK ($($r.Content.Length) bytes)"
} catch { Write-Error "  Failed: $_"; exit 1 }
Write-Output ""
Write-Output "[2/3] Parsing document list..."
$docs = New-Object System.Collections.ArrayList
function Walk { param($Node, $Path)
  $p = if ($Path) { "$Path > $Node.directory_name" } else { $Node.directory_name }
  if ($Node.leaf) { [void]$docs.Add(@{id=$Node.directory_id; name=$Node.directory_name; path=$p}) }
  foreach ($c in $Node.children) { Walk $c $p }
}
Walk $tree
$total = $docs.Count
Write-Output "  Found $total documents"
Write-Output ""
Write-Output "[3/3] Downloading documents..."
$success=0; $fail=0
$invalid = [System.IO.Path]::GetInvalidFileNameChars()
function San { param([string]$n) 
  if ([string]::IsNullOrWhiteSpace($n)) { return "untitled" }
  $r = ""; foreach ($ch in $n.ToCharArray()) { if ($invalid -contains $ch) { $r += "_" } else { $r += $ch } }; return $r
}
for ($i = 0; $i -lt $total; $i++) {
  $doc = $docs[$i]
  $parts = $doc.path -split " > "
  $dir = $OutputDir
  for ($j = 0; $j -lt ($parts.Length - 1); $j++) { $dir = Join-Path $dir (San $parts[$j]) }
  $fp = Join-Path $dir ((San $doc.name) + ".md")
  if (Test-Path $fp) { $success++; continue }
  try {
    $body = '{"directory_id":"' + $doc.id + '"}'
    $r = Invoke-WebRequest -Uri "https://miniapp.xiaohongshu.com/rmp/doc/fetch_doc_content" -Method POST -Body $body -ContentType "application/json" -UseBasicParsing
    $d = ($r.Content | ConvertFrom-Json).data
    New-Item -ItemType Directory -Path $dir -Force | Out-Null
    $md = "---`r`ntitle: $($d.doc_name)`r`nsource_id: $($d.doc_id)`r`ndirectory_id: $($doc.id)`r`nupdate_time: $($d.update_time)`r`npath: $($doc.path)`r`n---`r`n`r`n$($d.doc_content)"
    Set-Content -Path $fp -Value $md -Encoding UTF8
    $success++; Write-Output "  [$($i+1)/$total] $doc.name OK"
  } catch { $fail++; Write-Output "  [$($i+1)/$total] $doc.name FAIL: $_" }
  Start-Sleep -Milliseconds 50
}
Write-Output ""
$idx = @{source="Xiaohongshu Docs"; url="https://miniapp.xiaohongshu.com/doc"; download_time=(Get-Date -Format "yyyy-MM-dd HH:mm:ss"); total=$total; success=$success; fail=$fail}
$idx | ConvertTo-Json | Set-Content -Path (Join-Path $OutputDir "_index.json") -Encoding UTF8
Write-Output "Done! $success / $total OK"
Write-Output "Output: $OutputDir"
