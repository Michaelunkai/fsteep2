$ErrorActionPreference = 'SilentlyContinue'

Write-Host "=== SCANNING DISK SPACE (THIS MAY TAKE A FEW MINUTES) ===" -ForegroundColor Magenta
Write-Host ""

# System files
Write-Host "=== SYSTEM FILES ===" -ForegroundColor Yellow
$sysFiles = @{
    'hiberfil.sys' = 'C:\hiberfil.sys'
    'pagefile.sys' = 'C:\pagefile.sys'
    'swapfile.sys' = 'C:\swapfile.sys'
}
foreach ($name in $sysFiles.Keys) {
    $path = $sysFiles[$name]
    if (Test-Path $path) {
        $size = [math]::Round((Get-Item $path -Force).Length / 1GB, 2)
        Write-Host "  $name : ${size}GB"
    }
}

# Windows.old and upgrade remnants
Write-Host ""
Write-Host "=== UPGRADE REMNANTS ===" -ForegroundColor Yellow
$upgradePaths = @('C:\Windows.old', 'C:\$WINDOWS.~BT', 'C:\$WINDOWS.~WS', 'C:\$WinREAgent', 'C:\$SysReset')
foreach ($p in $upgradePaths) {
    if (Test-Path $p) {
        $size = [math]::Round((Get-ChildItem $p -Recurse -Force | Measure-Object -Property Length -Sum).Sum / 1GB, 2)
        Write-Host "  $p : ${size}GB" -ForegroundColor Red
    }
}

# WinSxS analysis
Write-Host ""
Write-Host "=== WINSXS ANALYSIS ===" -ForegroundColor Yellow
$winsxsRaw = (Get-ChildItem 'C:\Windows\WinSxS' -Force | Measure-Object).Count
Write-Host "  WinSxS folder count: $winsxsRaw"
# Use DISM to check actual reclaimable space
$dismResult = & Dism.exe /Online /Cleanup-Image /AnalyzeComponentStore 2>$null
if ($dismResult) {
    $dismResult | Where-Object { $_ -match 'Component Store Size|Reclaimable|Shared' } | ForEach-Object { Write-Host "  $_" }
}

# User profile
Write-Host ""
Write-Host "=== USER PROFILE BREAKDOWN (C:\Users\micha) ===" -ForegroundColor Yellow
$userPath = 'C:\Users\micha'
$subFolders = @('AppData\Local', 'AppData\Roaming', 'Downloads', 'Documents', 'Desktop', 'Videos', 'Pictures', 'Music', '.cache', '.npm', '.nuget', '.cargo', '.gradle', '.m2', 'go', '.conda', '.vscode', '.docker', 'OneDrive', 'source', 'projects', 'dev')
foreach ($sub in $subFolders) {
    $p = Join-Path $userPath $sub
    if (Test-Path $p) {
        $size = [math]::Round((Get-ChildItem $p -Recurse -Force | Measure-Object -Property Length -Sum).Sum / 1GB, 2)
        if ($size -gt 0.2) { Write-Host "  $sub : ${size}GB" }
    }
}

# node_modules scan
Write-Host ""
Write-Host "=== NODE_MODULES FOLDERS (Top 15 by size) ===" -ForegroundColor Yellow
$nmFolders = Get-ChildItem 'C:\Users' -Directory -Filter 'node_modules' -Recurse -Force -Depth 10 2>$null | ForEach-Object {
    $size = (Get-ChildItem $_.FullName -Recurse -Force | Measure-Object -Property Length -Sum).Sum
    [PSCustomObject]@{ Path = $_.FullName; SizeGB = [math]::Round($size / 1GB, 2) }
} | Sort-Object SizeGB -Descending | Select-Object -First 15

$totalNM = 0
foreach ($nm in $nmFolders) {
    if ($nm.SizeGB -gt 0.1) {
        Write-Host "  $($nm.Path) : $($nm.SizeGB)GB"
        $totalNM += $nm.SizeGB
    }
}
Write-Host "  TOTAL node_modules: ${totalNM}GB" -ForegroundColor Green

# .git folders
Write-Host ""
Write-Host "=== .GIT FOLDERS (Top 10 by size) ===" -ForegroundColor Yellow
$gitFolders = Get-ChildItem 'C:\Users' -Directory -Filter '.git' -Recurse -Force -Depth 10 2>$null | ForEach-Object {
    $size = (Get-ChildItem $_.FullName -Recurse -Force | Measure-Object -Property Length -Sum).Sum
    [PSCustomObject]@{ Path = $_.FullName; SizeGB = [math]::Round($size / 1GB, 2) }
} | Sort-Object SizeGB -Descending | Select-Object -First 10

$totalGit = 0
foreach ($g in $gitFolders) {
    if ($g.SizeGB -gt 0.05) {
        Write-Host "  $($g.Path) : $($g.SizeGB)GB"
        $totalGit += $g.SizeGB
    }
}
Write-Host "  TOTAL .git: ${totalGit}GB" -ForegroundColor Green

# Large files scan
Write-Host ""
Write-Host "=== LARGE FILES (>500MB) ===" -ForegroundColor Yellow
$largeFiles = Get-ChildItem 'C:\Users' -Recurse -Force -File 2>$null | Where-Object { $_.Length -gt 500MB } | Sort-Object Length -Descending | Select-Object -First 20
foreach ($f in $largeFiles) {
    $sizeGB = [math]::Round($f.Length / 1GB, 2)
    Write-Host "  $($f.FullName) : ${sizeGB}GB"
}

# Downloads folder detail
Write-Host ""
Write-Host "=== DOWNLOADS FOLDER DETAIL ===" -ForegroundColor Yellow
$dlPath = 'C:\Users\micha\Downloads'
if (Test-Path $dlPath) {
    $dlTotal = [math]::Round((Get-ChildItem $dlPath -Recurse -Force | Measure-Object -Property Length -Sum).Sum / 1GB, 2)
    Write-Host "  Total Downloads: ${dlTotal}GB"

    # By extension
    $byExt = Get-ChildItem $dlPath -Recurse -Force -File | Group-Object Extension | ForEach-Object {
        $size = ($_.Group | Measure-Object -Property Length -Sum).Sum
        [PSCustomObject]@{ Ext = $_.Name; SizeGB = [math]::Round($size / 1GB, 2); Count = $_.Count }
    } | Sort-Object SizeGB -Descending | Select-Object -First 10

    foreach ($e in $byExt) {
        if ($e.SizeGB -gt 0.1) {
            Write-Host "    $($e.Ext): $($e.SizeGB)GB ($($e.Count) files)"
        }
    }
}

# AppData breakdown
Write-Host ""
Write-Host "=== APPDATA LARGEST FOLDERS ===" -ForegroundColor Yellow
$appDataLocal = Get-ChildItem 'C:\Users\micha\AppData\Local' -Directory -Force 2>$null | ForEach-Object {
    $size = (Get-ChildItem $_.FullName -Recurse -Force 2>$null | Measure-Object -Property Length -Sum).Sum
    [PSCustomObject]@{ Path = $_.Name; SizeGB = [math]::Round($size / 1GB, 2) }
} | Sort-Object SizeGB -Descending | Select-Object -First 15

foreach ($a in $appDataLocal) {
    if ($a.SizeGB -gt 0.2) {
        Write-Host "  AppData\Local\$($a.Path) : $($a.SizeGB)GB"
    }
}

# System Restore
Write-Host ""
Write-Host "=== SYSTEM RESTORE POINTS ===" -ForegroundColor Yellow
$vss = vssadmin list shadows 2>$null
if ($vss) {
    $shadowCount = ($vss | Select-String 'Shadow Copy Volume').Count
    Write-Host "  Shadow copies found: $shadowCount"
} else {
    Write-Host "  No shadow copies or access denied"
}

# Windows cleanup potential
Write-Host ""
Write-Host "=== CLEANMGR POTENTIAL (Running analysis) ===" -ForegroundColor Yellow
# Set all cleanup options
$volCaches = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches'
Get-ChildItem $volCaches | ForEach-Object {
    Set-ItemProperty -Path $_.PSPath -Name StateFlags0099 -Value 2 -Type DWord -Force
}
Write-Host "  Run 'cleanmgr /sagerun:99' for full Disk Cleanup"

Write-Host ""
Write-Host "=== SCAN COMPLETE ===" -ForegroundColor Magenta
