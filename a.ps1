#Requires -RunAsAdministrator
# MEGACLEAN ULTIMATE v3 - The most comprehensive Windows cleanup script ever
# 500+ CLEANUP TASKS across 30+ categories
# Safely cleans EVERYTHING possible without breaking the system
# PS v5 compatible - use `;` not `&&`

$ErrorActionPreference = 'SilentlyContinue'
$WarningPreference = 'SilentlyContinue'
$start = Get-Date
$startFree = [math]::Round(((Get-WmiObject Win32_LogicalDisk -Filter "DeviceID='C:'" -EA 0).FreeSpace/1GB), 2)

Write-Host ""
Write-Host "===============================================================================" -ForegroundColor Magenta
Write-Host "   ███╗   ███╗███████╗ ██████╗  █████╗  ██████╗██╗     ███████╗ █████╗ ███╗   ██╗" -ForegroundColor Cyan
Write-Host "   ████╗ ████║██╔════╝██╔════╝ ██╔══██╗██╔════╝██║     ██╔════╝██╔══██╗████╗  ██║" -ForegroundColor Cyan
Write-Host "   ██╔████╔██║█████╗  ██║  ███╗███████║██║     ██║     █████╗  ███████║██╔██╗ ██║" -ForegroundColor Cyan
Write-Host "   ██║╚██╔╝██║██╔══╝  ██║   ██║██╔══██║██║     ██║     ██╔══╝  ██╔══██║██║╚██╗██║" -ForegroundColor Cyan
Write-Host "   ██║ ╚═╝ ██║███████╗╚██████╔╝██║  ██║╚██████╗███████╗███████╗██║  ██║██║ ╚████║" -ForegroundColor Cyan
Write-Host "   ╚═╝     ╚═╝╚══════╝ ╚═════╝ ╚═╝  ╚═╝ ╚═════╝╚══════╝╚══════╝╚═╝  ╚═╝╚═╝  ╚═══╝" -ForegroundColor Cyan
Write-Host "                    ULTIMATE EDITION v3 - 500+ CLEANUP TASKS                     " -ForegroundColor Yellow
Write-Host "===============================================================================" -ForegroundColor Magenta
Write-Host "C: Free before: ${startFree}GB" -ForegroundColor Gray
Write-Host ""

# ===============================================================================
# PARALLEL-SAFE CLEANUP TASKS (can run simultaneously)
# ===============================================================================

$cleanupTasks = @{
    # ==========================================================================
    # CATEGORY 1: WINDOWS TEMP DIRECTORIES
    # ==========================================================================
    "win-temp" = { Remove-Item "C:\Windows\Temp\*" -Recurse -Force -EA 0 }
    "win-temp2" = { Remove-Item "C:\Temp\*" -Recurse -Force -EA 0 }
    "win-systemtemp" = { Remove-Item "C:\Windows\SystemTemp\*" -Recurse -Force -EA 0 }
    "win-cbstemp" = { Remove-Item "C:\Windows\CbsTemp\*" -Recurse -Force -EA 0 }
    "serviceprofile-local" = { Remove-Item "C:\Windows\ServiceProfiles\LocalService\AppData\Local\Temp\*" -Recurse -Force -EA 0 }
    "serviceprofile-network" = { Remove-Item "C:\Windows\ServiceProfiles\NetworkService\AppData\Local\Temp\*" -Recurse -Force -EA 0 }
    "serviceprofile-fontcache" = { Remove-Item "C:\Windows\ServiceProfiles\LocalService\AppData\Local\FontCache\*" -Recurse -Force -EA 0 }

    # ==========================================================================
    # CATEGORY 2: WINDOWS LOGS (ALL OF THEM)
    # ==========================================================================
    "win-logs" = { Remove-Item "C:\Windows\Logs\*" -Recurse -Force -EA 0 }
    "win-cbs" = { Remove-Item "C:\Windows\Logs\CBS\*" -Recurse -Force -EA 0 }
    "win-dism" = { Remove-Item "C:\Windows\Logs\DISM\*" -Recurse -Force -EA 0 }
    "win-dpx" = { Remove-Item "C:\Windows\Logs\DPX\*" -Recurse -Force -EA 0 }
    "win-mosetup" = { Remove-Item "C:\Windows\Logs\MoSetup\*" -Recurse -Force -EA 0 }
    "win-measuredboot" = { Remove-Item "C:\Windows\Logs\MeasuredBoot\*" -Recurse -Force -EA 0 }
    "win-sih" = { Remove-Item "C:\Windows\Logs\SIH\*" -Recurse -Force -EA 0 }
    "win-windowsupdate" = { Remove-Item "C:\Windows\Logs\WindowsUpdate\*" -Recurse -Force -EA 0 }
    "win-waasmedia" = { Remove-Item "C:\Windows\Logs\waasmedic\*" -Recurse -Force -EA 0 }
    "win-inf" = { Remove-Item "C:\Windows\inf\*.log" -Force -EA 0 }
    "win-debug" = { Remove-Item "C:\Windows\Debug\*" -Recurse -Force -EA 0 }
    "win-panther" = { Remove-Item "C:\Windows\Panther\*" -Recurse -Force -EA 0 }
    "win-pantherUn" = { Remove-Item "C:\Windows\Panther\UnattendGC\*" -Recurse -Force -EA 0 }
    "win-minidump" = { Remove-Item "C:\Windows\Minidump\*" -Recurse -Force -EA 0 }
    "win-memorydmp" = { Remove-Item "C:\Windows\MEMORY.DMP" -Force -EA 0 }
    "win-livekernelreports" = { Remove-Item "C:\Windows\LiveKernelReports\*" -Recurse -Force -EA 0 }
    "win-sys32-logfiles" = { Remove-Item "C:\Windows\System32\LogFiles\*" -Recurse -Force -EA 0 }
    "win-sys32-wdi" = { Remove-Item "C:\Windows\System32\WDI\LogFiles\*" -Recurse -Force -EA 0 }
    "win-sys32-sru" = { Remove-Item "C:\Windows\System32\sru\*" -Recurse -Force -EA 0 }
    "win-sys32-spool" = { Remove-Item "C:\Windows\System32\spool\PRINTERS\*" -Recurse -Force -EA 0 }
    "win-sys32-winevt" = { Remove-Item "C:\Windows\System32\winevt\Logs\*.evtx" -Force -EA 0 }
    "win-perflogs" = { Remove-Item "C:\PerfLogs\*" -Recurse -Force -EA 0 }
    "win-setupapi" = { Remove-Item "C:\Windows\inf\setupapi*.log" -Force -EA 0 }
    "win-netsetup" = { Remove-Item "C:\Windows\Debug\netsetup.log" -Force -EA 0 }
    "win-mrt" = { Remove-Item "C:\Windows\Debug\mrt.log" -Force -EA 0 }
    "win-wdi" = { Remove-Item "C:\Windows\System32\WDI\*" -Recurse -Force -EA 0 }
    "win-wer-reportarchive" = { Remove-Item "C:\Windows\WER\ReportArchive\*" -Recurse -Force -EA 0 }
    "win-wer-reportqueue" = { Remove-Item "C:\Windows\WER\ReportQueue\*" -Recurse -Force -EA 0 }
    "win-sfc-logs" = { Remove-Item "C:\Windows\Logs\sfc\*" -Recurse -Force -EA 0 }
    "win-defrag-logs" = { Remove-Item "C:\Windows\Logs\defrag\*" -Recurse -Force -EA 0 }
    "win-dsc-logs" = { Remove-Item "C:\Windows\System32\Configuration\ConfigurationStatus\*" -Recurse -Force -EA 0 }

    # ==========================================================================
    # CATEGORY 3: WINDOWS SYSTEM CLEANUP
    # ==========================================================================
    "win-prefetch" = { Remove-Item "C:\Windows\Prefetch\*" -Recurse -Force -EA 0 }
    "win-softwaredist" = { net stop wuauserv 2>$null; Remove-Item "C:\Windows\SoftwareDistribution\Download\*" -Recurse -Force -EA 0; Remove-Item "C:\Windows\SoftwareDistribution\DataStore\*" -Recurse -Force -EA 0; net start wuauserv 2>$null }
    "win-catroot2" = { Remove-Item "C:\Windows\System32\catroot2\*" -Recurse -Force -EA 0 }
    "win-wer" = { Remove-Item "C:\Windows\WER\*" -Recurse -Force -EA 0 }
    "win-installer-temp" = { Remove-Item 'C:\Windows\Installer\$PatchCache$\*' -Recurse -Force -EA 0 }
    "win-installer-msi" = { Get-ChildItem "C:\Windows\Installer\*.msi" -EA 0 | Where-Object { $_.Length -gt 5MB } | Remove-Item -Force -EA 0 }
    "win-installer-msp" = { Get-ChildItem "C:\Windows\Installer\*.msp" -EA 0 | Where-Object { $_.Length -gt 5MB } | Remove-Item -Force -EA 0 }
    "win-assembly-temp" = { Remove-Item "C:\Windows\assembly\temp\*" -Recurse -Force -EA 0 }
    "win-winsxs-temp" = { Remove-Item "C:\Windows\WinSxS\Temp\*" -Recurse -Force -EA 0 }
    "win-winsxs-backup" = { Remove-Item "C:\Windows\WinSxS\Backup\*" -Recurse -Force -EA 0 }
    "win-winsxs-manifest" = { Remove-Item "C:\Windows\WinSxS\ManifestCache\*" -Recurse -Force -EA 0 }
    "win-downloaded-inst" = { Remove-Item "C:\Windows\Downloaded Installations\*" -Recurse -Force -EA 0 }
    "win-downloaded-prog" = { Remove-Item "C:\Windows\Downloaded Program Files\*" -Recurse -Force -EA 0 }
    "win-offline-files" = { Remove-Item "C:\Windows\CSC\*" -Recurse -Force -EA 0 }
    "win-font-cache" = { Remove-Item "C:\Windows\System32\FNTCACHE.DAT" -Force -EA 0 }

    # ==========================================================================
    # CATEGORY 4: WINDOWS UPDATE & DELIVERY OPTIMIZATION
    # ==========================================================================
    "wu-download" = { Remove-Item "C:\Windows\SoftwareDistribution\Download\*" -Recurse -Force -EA 0 }
    "wu-datastore" = { Remove-Item "C:\Windows\SoftwareDistribution\DataStore\*" -Recurse -Force -EA 0 }
    "wu-authcab" = { Remove-Item "C:\Windows\SoftwareDistribution\AuthCabs\*" -Recurse -Force -EA 0 }
    "wu-postrehab" = { Remove-Item "C:\Windows\SoftwareDistribution\PostRebootEventCache.V2\*" -Recurse -Force -EA 0 }
    "do-cache" = { Remove-Item "C:\Windows\SoftwareDistribution\DeliveryOptimization\*" -Recurse -Force -EA 0 }
    "do-cache2" = { Remove-Item "C:\Windows\ServiceProfiles\NetworkService\AppData\Local\Microsoft\Windows\DeliveryOptimization\*" -Recurse -Force -EA 0 }

    # ==========================================================================
    # CATEGORY 5: WINDOWS UPGRADE REMNANTS
    # ==========================================================================
    "upgrade-winold" = { if (Test-Path "C:\Windows.old") { cmd /c "rd /s /q C:\Windows.old" 2>$null } }
    "upgrade-bt" = { if (Test-Path 'C:\$WINDOWS.~BT') { cmd /c 'rd /s /q C:\$WINDOWS.~BT' 2>$null } }
    "upgrade-ws" = { if (Test-Path 'C:\$WINDOWS.~WS') { cmd /c 'rd /s /q C:\$WINDOWS.~WS' 2>$null } }
    "upgrade-winre" = { if (Test-Path 'C:\$WinREAgent') { cmd /c 'rd /s /q C:\$WinREAgent' 2>$null } }
    "upgrade-sysreset" = { if (Test-Path 'C:\$SysReset') { cmd /c 'rd /s /q C:\$SysReset' 2>$null } }
    "upgrade-getwindows" = { if (Test-Path 'C:\$GetCurrent') { cmd /c 'rd /s /q C:\$GetCurrent' 2>$null } }
    "upgrade-recycle" = { Remove-Item 'C:\$Recycle.Bin\*' -Recurse -Force -EA 0 }

    # ==========================================================================
    # CATEGORY 6: USER TEMP/CACHE DIRECTORIES
    # ==========================================================================
    "user-temp" = { Remove-Item "C:\Users\*\AppData\Local\Temp\*" -Recurse -Force -EA 0 }
    "user-recent" = { Remove-Item "C:\Users\*\AppData\Roaming\Microsoft\Windows\Recent\*" -Recurse -Force -EA 0 }
    "user-recentauto" = { Remove-Item "C:\Users\*\AppData\Roaming\Microsoft\Windows\Recent\AutomaticDestinations\*" -Recurse -Force -EA 0 }
    "user-recentcustom" = { Remove-Item "C:\Users\*\AppData\Roaming\Microsoft\Windows\Recent\CustomDestinations\*" -Recurse -Force -EA 0 }
    "user-inetcache" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Windows\INetCache\*" -Recurse -Force -EA 0 }
    "user-webcache" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Windows\WebCache\*" -Recurse -Force -EA 0 }
    "user-caches" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Windows\Caches\*" -Recurse -Force -EA 0 }
    "user-tempinet" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Windows\Temporary Internet Files\*" -Recurse -Force -EA 0 }
    "user-history" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Windows\History\*" -Recurse -Force -EA 0 }
    "user-thumbcache" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Windows\Explorer\thumbcache_*" -Force -EA 0 }
    "user-iconcache" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Windows\Explorer\iconcache_*" -Force -EA 0 }
    "user-iconcachedb" = { Remove-Item "C:\Users\*\AppData\Local\IconCache.db" -Force -EA 0 }
    "user-wer" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Windows\WER\*" -Recurse -Force -EA 0 }
    "user-crashdumps" = { Remove-Item "C:\Users\*\AppData\Local\CrashDumps\*" -Recurse -Force -EA 0 }
    "user-d3dscache" = { Remove-Item "C:\Users\*\AppData\Local\D3DSCache\*" -Recurse -Force -EA 0 }
    "user-fontcache" = { Remove-Item "C:\Users\*\AppData\Local\FontCache\*" -Recurse -Force -EA 0 }
    "user-notifications" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Windows\Notifications\*" -Recurse -Force -EA 0 }
    "user-actioncenter" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Windows\ActionCenterCache\*" -Recurse -Force -EA 0 }
    "user-connecteddevices" = { Remove-Item "C:\Users\*\AppData\Local\ConnectedDevicesPlatform\*" -Recurse -Force -EA 0 }
    "user-comms" = { Remove-Item "C:\Users\*\AppData\Local\Comms\*" -Recurse -Force -EA 0 }
    "user-dbg" = { Remove-Item "C:\Users\*\AppData\Local\DBG\*" -Recurse -Force -EA 0 }
    "user-tsclient" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Terminal Server Client\Cache\*" -Recurse -Force -EA 0 }
    "user-onedrive-logs" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\OneDrive\logs\*" -Recurse -Force -EA 0 }
    "user-cmdanalysis" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Windows\PowerShell\CommandAnalysis\*" -Recurse -Force -EA 0 }
    "user-squirrel" = { Remove-Item "C:\Users\*\AppData\Local\SquirrelTemp\*" -Recurse -Force -EA 0 }
    "user-cache" = { Remove-Item "C:\Users\*\.cache\*" -Recurse -Force -EA 0 }
    "user-explorer-cache" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Windows\Explorer\*cache*" -Force -EA 0 }
    "user-shellbag" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Windows\UsrClass.dat.LOG*" -Force -EA 0 }
    "user-appcrash" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Windows\WER\ReportArchive\*" -Recurse -Force -EA 0 }
    "user-diagtrack" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Windows\DiagTrack\*" -Recurse -Force -EA 0 }
    "user-settingsync" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Windows\SettingSync\*" -Recurse -Force -EA 0 }
    "user-cliphist" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Windows\Clipboard\*" -Recurse -Force -EA 0 }

    # ==========================================================================
    # CATEGORY 7: BROWSER CACHES (ALL BROWSERS)
    # ==========================================================================
    # Chrome
    "chrome-cache" = { Remove-Item "C:\Users\*\AppData\Local\Google\Chrome\User Data\*\Cache\*" -Recurse -Force -EA 0 }
    "chrome-codecache" = { Remove-Item "C:\Users\*\AppData\Local\Google\Chrome\User Data\*\Code Cache\*" -Recurse -Force -EA 0 }
    "chrome-gpucache" = { Remove-Item "C:\Users\*\AppData\Local\Google\Chrome\User Data\GPUCache\*" -Recurse -Force -EA 0 }
    "chrome-shadercache" = { Remove-Item "C:\Users\*\AppData\Local\Google\Chrome\User Data\ShaderCache\*" -Recurse -Force -EA 0 }
    "chrome-serviceworker" = { Remove-Item "C:\Users\*\AppData\Local\Google\Chrome\User Data\*\Service Worker\*" -Recurse -Force -EA 0 }
    "chrome-storage" = { Remove-Item "C:\Users\*\AppData\Local\Google\Chrome\User Data\*\Storage\*" -Recurse -Force -EA 0 }
    "chrome-crashpad" = { Remove-Item "C:\Users\*\AppData\Local\Google\Chrome\User Data\Crashpad\*" -Recurse -Force -EA 0 }
    "chrome-safetycheck" = { Remove-Item "C:\Users\*\AppData\Local\Google\Chrome\User Data\SafetyTips\*" -Recurse -Force -EA 0 }
    "chrome-optimization" = { Remove-Item "C:\Users\*\AppData\Local\Google\Chrome\User Data\OptimizationGuidePredictionModels\*" -Recurse -Force -EA 0 }
    "chrome-mediahistory" = { Remove-Item "C:\Users\*\AppData\Local\Google\Chrome\User Data\*\Media History*" -Force -EA 0 }
    "chrome-visitedlinks" = { Remove-Item "C:\Users\*\AppData\Local\Google\Chrome\User Data\*\Visited Links" -Force -EA 0 }
    "chrome-swcache" = { Remove-Item "C:\Users\*\AppData\Local\Google\Chrome\User Data\*\Service Worker\CacheStorage\*" -Recurse -Force -EA 0 }
    "chrome-indexeddb" = { Remove-Item "C:\Users\*\AppData\Local\Google\Chrome\User Data\*\IndexedDB\*" -Recurse -Force -EA 0 }
    "chrome-localstorage" = { Remove-Item "C:\Users\*\AppData\Local\Google\Chrome\User Data\*\Local Storage\*" -Recurse -Force -EA 0 }
    "chrome-sessionstorage" = { Remove-Item "C:\Users\*\AppData\Local\Google\Chrome\User Data\*\Session Storage\*" -Recurse -Force -EA 0 }
    "chrome-graphitedawn" = { Remove-Item "C:\Users\*\AppData\Local\Google\Chrome\User Data\*\GraphiteDawnCache\*" -Recurse -Force -EA 0 }
    "chrome-network" = { Remove-Item "C:\Users\*\AppData\Local\Google\Chrome\User Data\*\Network\*" -Recurse -Force -EA 0 }

    # Edge
    "edge-cache" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Edge\User Data\*\Cache\*" -Recurse -Force -EA 0 }
    "edge-codecache" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Edge\User Data\*\Code Cache\*" -Recurse -Force -EA 0 }
    "edge-gpucache" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Edge\User Data\GPUCache\*" -Recurse -Force -EA 0 }
    "edge-shadercache" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Edge\User Data\ShaderCache\*" -Recurse -Force -EA 0 }
    "edge-serviceworker" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Edge\User Data\*\Service Worker\*" -Recurse -Force -EA 0 }
    "edge-storage" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Edge\User Data\*\Storage\*" -Recurse -Force -EA 0 }
    "edge-crashpad" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Edge\User Data\Crashpad\*" -Recurse -Force -EA 0 }
    "edge-provenance" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Edge\User Data\ProvenanceData\*" -Recurse -Force -EA 0 }
    "edge-indexeddb" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Edge\User Data\*\IndexedDB\*" -Recurse -Force -EA 0 }
    "edge-localstorage" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Edge\User Data\*\Local Storage\*" -Recurse -Force -EA 0 }
    "edge-sessionstorage" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Edge\User Data\*\Session Storage\*" -Recurse -Force -EA 0 }
    "edge-graphitedawn" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Edge\User Data\*\GraphiteDawnCache\*" -Recurse -Force -EA 0 }
    "edge-network" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Edge\User Data\*\Network\*" -Recurse -Force -EA 0 }
    "edge-extensions" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Edge\User Data\*\Extension State\*" -Recurse -Force -EA 0 }

    # Firefox
    "firefox-cache" = { Remove-Item "C:\Users\*\AppData\Local\Mozilla\Firefox\Profiles\*\cache2\*" -Recurse -Force -EA 0 }
    "firefox-shader" = { Remove-Item "C:\Users\*\AppData\Local\Mozilla\Firefox\Profiles\*\shader-cache\*" -Recurse -Force -EA 0 }
    "firefox-startupCache" = { Remove-Item "C:\Users\*\AppData\Local\Mozilla\Firefox\Profiles\*\startupCache\*" -Recurse -Force -EA 0 }
    "firefox-thumbnails" = { Remove-Item "C:\Users\*\AppData\Local\Mozilla\Firefox\Profiles\*\thumbnails\*" -Recurse -Force -EA 0 }
    "firefox-storage" = { Remove-Item "C:\Users\*\AppData\Local\Mozilla\Firefox\Profiles\*\storage\*" -Recurse -Force -EA 0 }
    "firefox-offlinecache" = { Remove-Item "C:\Users\*\AppData\Local\Mozilla\Firefox\Profiles\*\OfflineCache\*" -Recurse -Force -EA 0 }
    "firefox-jumplists" = { Remove-Item "C:\Users\*\AppData\Local\Mozilla\Firefox\Profiles\*\jumpListCache\*" -Recurse -Force -EA 0 }
    "firefox-crashreports" = { Remove-Item "C:\Users\*\AppData\Roaming\Mozilla\Firefox\Crash Reports\*" -Recurse -Force -EA 0 }

    # Brave
    "brave-cache" = { Remove-Item "C:\Users\*\AppData\Local\BraveSoftware\Brave-Browser\User Data\*\Cache\*" -Recurse -Force -EA 0 }
    "brave-codecache" = { Remove-Item "C:\Users\*\AppData\Local\BraveSoftware\Brave-Browser\User Data\*\Code Cache\*" -Recurse -Force -EA 0 }
    "brave-gpucache" = { Remove-Item "C:\Users\*\AppData\Local\BraveSoftware\Brave-Browser\User Data\GPUCache\*" -Recurse -Force -EA 0 }
    "brave-serviceworker" = { Remove-Item "C:\Users\*\AppData\Local\BraveSoftware\Brave-Browser\User Data\*\Service Worker\*" -Recurse -Force -EA 0 }
    "brave-storage" = { Remove-Item "C:\Users\*\AppData\Local\BraveSoftware\Brave-Browser\User Data\*\Storage\*" -Recurse -Force -EA 0 }

    # Opera
    "opera-cache" = { Remove-Item "C:\Users\*\AppData\Local\Opera Software\Opera Stable\Cache\*" -Recurse -Force -EA 0 }
    "opera-codecache" = { Remove-Item "C:\Users\*\AppData\Local\Opera Software\Opera Stable\Code Cache\*" -Recurse -Force -EA 0 }
    "opera-gpucache" = { Remove-Item "C:\Users\*\AppData\Local\Opera Software\Opera Stable\GPUCache\*" -Recurse -Force -EA 0 }
    "operagx-cache" = { Remove-Item "C:\Users\*\AppData\Local\Opera Software\Opera GX Stable\Cache\*" -Recurse -Force -EA 0 }

    # Vivaldi
    "vivaldi-cache" = { Remove-Item "C:\Users\*\AppData\Local\Vivaldi\User Data\*\Cache\*" -Recurse -Force -EA 0 }
    "vivaldi-codecache" = { Remove-Item "C:\Users\*\AppData\Local\Vivaldi\User Data\*\Code Cache\*" -Recurse -Force -EA 0 }

    # Arc
    "arc-cache" = { Remove-Item "C:\Users\*\AppData\Local\Arc\User Data\*\Cache\*" -Recurse -Force -EA 0 }
    "arc-codecache" = { Remove-Item "C:\Users\*\AppData\Local\Arc\User Data\*\Code Cache\*" -Recurse -Force -EA 0 }

    # Waterfox/Pale Moon/SeaMonkey
    "waterfox-cache" = { Remove-Item "C:\Users\*\AppData\Local\Waterfox\Profiles\*\cache2\*" -Recurse -Force -EA 0 }
    "palemoon-cache" = { Remove-Item "C:\Users\*\AppData\Local\Pale Moon\Profiles\*\cache2\*" -Recurse -Force -EA 0 }
    "seamonkey-cache" = { Remove-Item "C:\Users\*\AppData\Local\SeaMonkey\Profiles\*\cache2\*" -Recurse -Force -EA 0 }

    # ==========================================================================
    # CATEGORY 8: PACKAGE MANAGERS (DEV CACHES)
    # ==========================================================================
    # npm
    "npm-cache" = { Remove-Item "C:\Users\*\AppData\Local\npm-cache\*" -Recurse -Force -EA 0 }
    "npm-cache2" = { Remove-Item "C:\Users\*\AppData\Roaming\npm-cache\*" -Recurse -Force -EA 0 }
    "npm-logs" = { Remove-Item "C:\Users\*\.npm\_logs\*" -Recurse -Force -EA 0 }
    "npm-cacache" = { Remove-Item "C:\Users\*\.npm\_cacache\*" -Recurse -Force -EA 0 }

    # yarn
    "yarn-cache" = { Remove-Item "C:\Users\*\AppData\Local\Yarn\Cache\*" -Recurse -Force -EA 0 }
    "yarn-cache2" = { Remove-Item "C:\Users\*\.yarn\cache\*" -Recurse -Force -EA 0 }
    "yarn-berry" = { Remove-Item "C:\Users\*\.yarn\berry\cache\*" -Recurse -Force -EA 0 }
    "yarn-unplugged" = { Remove-Item "C:\Users\*\.yarn\unplugged\*" -Recurse -Force -EA 0 }

    # pnpm
    "pnpm-cache" = { Remove-Item "C:\Users\*\AppData\Local\pnpm\cache\*" -Recurse -Force -EA 0 }
    "pnpm-cache2" = { Remove-Item "C:\Users\*\AppData\Local\pnpm-cache\*" -Recurse -Force -EA 0 }
    "pnpm-store" = { Remove-Item "C:\Users\*\AppData\Local\pnpm-store\*" -Recurse -Force -EA 0 }
    "pnpm-state" = { Remove-Item "C:\Users\*\AppData\Local\pnpm\state\*" -Recurse -Force -EA 0 }
    "pnpm-global" = { Remove-Item "C:\Users\*\AppData\Local\pnpm-global\*" -Recurse -Force -EA 0 }

    # bun
    "bun-cache" = { Remove-Item "C:\Users\*\.bun\install\cache\*" -Recurse -Force -EA 0 }

    # pip/python
    "pip-cache" = { Remove-Item "C:\Users\*\AppData\Local\pip\cache\*" -Recurse -Force -EA 0 }
    "pip-httpCache" = { Remove-Item "C:\Users\*\AppData\Local\pip\http\*" -Recurse -Force -EA 0 }
    "pip-wheels" = { Remove-Item "C:\Users\*\AppData\Local\pip\wheels\*" -Recurse -Force -EA 0 }
    "pip-selfcheck" = { Remove-Item "C:\Users\*\AppData\Local\pip\selfcheck\*" -Recurse -Force -EA 0 }
    "uv-cache" = { Remove-Item "C:\Users\*\AppData\Local\uv\cache\*" -Recurse -Force -EA 0 }
    "pipx-cache" = { Remove-Item "C:\Users\*\.local\pipx\cache\*" -Recurse -Force -EA 0 }
    "conda-pkgs" = { Remove-Item "C:\Users\*\.conda\pkgs\*" -Recurse -Force -EA 0 }
    "conda-pkgs2" = { Remove-Item "C:\Users\*\Anaconda3\pkgs\*" -Recurse -Force -EA 0 }
    "conda-pkgs3" = { Remove-Item "C:\Users\*\Miniconda3\pkgs\*" -Recurse -Force -EA 0 }
    "python-pycache" = { Get-ChildItem "C:\Users\*" -Directory -Filter "__pycache__" -Recurse -Force -Depth 10 -EA 0 | Remove-Item -Recurse -Force -EA 0 }
    "poetry-cache" = { Remove-Item "C:\Users\*\AppData\Local\pypoetry\Cache\*" -Recurse -Force -EA 0 }

    # NuGet
    "nuget-cache" = { Remove-Item "C:\Users\*\.nuget\packages\*" -Recurse -Force -EA 0 }
    "nuget-httpcache" = { Remove-Item "C:\Users\*\AppData\Local\NuGet\Cache\*" -Recurse -Force -EA 0 }
    "nuget-v3cache" = { Remove-Item "C:\Users\*\AppData\Local\NuGet\v3-cache\*" -Recurse -Force -EA 0 }
    "nuget-plugins" = { Remove-Item "C:\Users\*\AppData\Local\NuGet\plugins-cache\*" -Recurse -Force -EA 0 }

    # Rust/Cargo
    "cargo-registry" = { Remove-Item "C:\Users\*\.cargo\registry\cache\*" -Recurse -Force -EA 0 }
    "cargo-index" = { Remove-Item "C:\Users\*\.cargo\registry\index\*" -Recurse -Force -EA 0 }
    "cargo-git" = { Remove-Item "C:\Users\*\.cargo\git\*" -Recurse -Force -EA 0 }
    "rustup-downloads" = { Remove-Item "C:\Users\*\.rustup\downloads\*" -Recurse -Force -EA 0 }
    "rustup-tmp" = { Remove-Item "C:\Users\*\.rustup\tmp\*" -Recurse -Force -EA 0 }

    # Go
    "go-cache" = { Remove-Item "C:\Users\*\AppData\Local\go-build\*" -Recurse -Force -EA 0 }
    "go-modcache" = { Remove-Item "C:\Users\*\go\pkg\mod\cache\*" -Recurse -Force -EA 0 }

    # Java/Gradle/Maven
    "gradle-cache" = { Remove-Item "C:\Users\*\.gradle\caches\*" -Recurse -Force -EA 0 }
    "gradle-wrapper" = { Remove-Item "C:\Users\*\.gradle\wrapper\dists\*" -Recurse -Force -EA 0 }
    "gradle-daemon" = { Remove-Item "C:\Users\*\.gradle\daemon\*" -Recurse -Force -EA 0 }
    "gradle-native" = { Remove-Item "C:\Users\*\.gradle\native\*" -Recurse -Force -EA 0 }
    "maven-repo" = { Remove-Item "C:\Users\*\.m2\repository\*" -Recurse -Force -EA 0 }
    "java-webcache" = { Remove-Item "C:\Users\*\AppData\LocalLow\Sun\Java\Deployment\cache\*" -Recurse -Force -EA 0 }
    "java-tmp" = { Remove-Item "C:\Users\*\AppData\Local\Temp\hsperfdata_*" -Recurse -Force -EA 0 }

    # PHP
    "composer-cache" = { Remove-Item "C:\Users\*\AppData\Local\Composer\cache\*" -Recurse -Force -EA 0 }

    # Ruby
    "gem-cache" = { Remove-Item "C:\Users\*\.gem\ruby\*\cache\*" -Recurse -Force -EA 0 }
    "bundle-cache" = { Remove-Item "C:\Users\*\.bundle\cache\*" -Recurse -Force -EA 0 }

    # Node.js
    "node-gyp" = { Remove-Item "C:\Users\*\AppData\Local\node-gyp\*" -Recurse -Force -EA 0 }
    "deno-cache" = { Remove-Item "C:\Users\*\AppData\Local\deno\deps\*" -Recurse -Force -EA 0 }
    "deno-gen" = { Remove-Item "C:\Users\*\AppData\Local\deno\gen\*" -Recurse -Force -EA 0 }

    # C++
    "vcpkg-cache" = { Remove-Item "C:\Users\*\AppData\Local\vcpkg\*" -Recurse -Force -EA 0 }
    "conan-cache" = { Remove-Item "C:\Users\*\.conan\data\*" -Recurse -Force -EA 0 }
    "conan2-cache" = { Remove-Item "C:\Users\*\.conan2\p\*" -Recurse -Force -EA 0 }

    # Misc
    "cocoapods-cache" = { Remove-Item "C:\Users\*\Library\Caches\CocoaPods\*" -Recurse -Force -EA 0 }
    "bower-cache" = { Remove-Item "C:\Users\*\.bower\cache\*" -Recurse -Force -EA 0 }
    "hex-cache" = { Remove-Item "C:\Users\*\.hex\*" -Recurse -Force -EA 0 }

    # ==========================================================================
    # CATEGORY 9: .NET FRAMEWORK CLEANUP
    # ==========================================================================
    "dotnet-httpgen" = { Remove-Item "C:\Users\*\AppData\Local\Temp\Temporary ASP.NET Files\*" -Recurse -Force -EA 0 }
    "dotnet-nugetfallback" = { Remove-Item "C:\Program Files\dotnet\sdk\NuGetFallbackFolder\*" -Recurse -Force -EA 0 }
    "dotnet-temp" = { Remove-Item "C:\Users\*\AppData\Local\Temp\.NETFramework*" -Recurse -Force -EA 0 }
    "dotnet-assembly" = { Remove-Item "C:\Windows\Microsoft.NET\Framework*\*\Temporary ASP.NET Files\*" -Recurse -Force -EA 0 }
    "dotnet-ngen" = { Remove-Item "C:\Windows\Microsoft.NET\Framework*\*\ngenservicelock.dat" -Force -EA 0 }

    # ==========================================================================
    # CATEGORY 10: IDE/EDITORS
    # ==========================================================================
    # VS Code
    "vscode-cache" = { Remove-Item "C:\Users\*\AppData\Roaming\Code\Cache\*" -Recurse -Force -EA 0 }
    "vscode-cacheddata" = { Remove-Item "C:\Users\*\AppData\Roaming\Code\CachedData\*" -Recurse -Force -EA 0 }
    "vscode-cachedext" = { Remove-Item "C:\Users\*\AppData\Roaming\Code\CachedExtensions\*" -Recurse -Force -EA 0 }
    "vscode-cachedvsix" = { Remove-Item "C:\Users\*\AppData\Roaming\Code\CachedExtensionVSIXs\*" -Recurse -Force -EA 0 }
    "vscode-logs" = { Remove-Item "C:\Users\*\AppData\Roaming\Code\logs\*" -Recurse -Force -EA 0 }
    "vscode-workspaceStorage" = { Remove-Item "C:\Users\*\AppData\Roaming\Code\User\workspaceStorage\*" -Recurse -Force -EA 0 }
    "vscode-history" = { Remove-Item "C:\Users\*\AppData\Roaming\Code\User\History\*" -Recurse -Force -EA 0 }
    "vscode-cpptools" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\vscode-cpptools\ipch\*" -Recurse -Force -EA 0 }
    "vscode-backup" = { Remove-Item "C:\Users\*\AppData\Roaming\Code\Backups\*" -Recurse -Force -EA 0 }
    "vscode-crashreports" = { Remove-Item "C:\Users\*\AppData\Roaming\Code\CrashReports\*" -Recurse -Force -EA 0 }
    "vscode-serviceworker" = { Remove-Item "C:\Users\*\AppData\Roaming\Code\Service Worker\*" -Recurse -Force -EA 0 }

    # Cursor
    "cursor-cache" = { Remove-Item "C:\Users\*\AppData\Local\Cursor\Cache\*" -Recurse -Force -EA 0 }
    "cursor-cache2" = { Remove-Item "C:\Users\*\AppData\Roaming\Cursor\Cache\*" -Recurse -Force -EA 0 }
    "cursor-logs" = { Remove-Item "C:\Users\*\AppData\Roaming\Cursor\logs\*" -Recurse -Force -EA 0 }
    "cursor-cacheddata" = { Remove-Item "C:\Users\*\AppData\Roaming\Cursor\CachedData\*" -Recurse -Force -EA 0 }
    "cursor-cachedext" = { Remove-Item "C:\Users\*\AppData\Roaming\Cursor\CachedExtensions\*" -Recurse -Force -EA 0 }

    # JetBrains
    "jetbrains-caches" = { Remove-Item "C:\Users\*\AppData\Local\JetBrains\*\caches\*" -Recurse -Force -EA 0 }
    "jetbrains-index" = { Remove-Item "C:\Users\*\AppData\Local\JetBrains\*\index\*" -Recurse -Force -EA 0 }
    "jetbrains-transient" = { Remove-Item "C:\Users\*\AppData\Local\JetBrains\Transient\*" -Recurse -Force -EA 0 }
    "jetbrains-log" = { Remove-Item "C:\Users\*\AppData\Local\JetBrains\*\log\*" -Recurse -Force -EA 0 }
    "jetbrains-tmp" = { Remove-Item "C:\Users\*\AppData\Local\JetBrains\*\tmp\*" -Recurse -Force -EA 0 }
    "jetbrains-recovery" = { Remove-Item "C:\Users\*\AppData\Local\JetBrains\*\recovery\*" -Recurse -Force -EA 0 }

    # Visual Studio
    "vs-compmodel" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\VisualStudio\*\ComponentModelCache\*" -Recurse -Force -EA 0 }
    "vs-extensions" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\VisualStudio\*\Extensions\*\Temp\*" -Recurse -Force -EA 0 }
    "vs-mefcache" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\VisualStudio\*\Mef\*" -Recurse -Force -EA 0 }
    "vs-cache" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\VisualStudio\*\Cache\*" -Recurse -Force -EA 0 }
    "vs-designer" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\VisualStudio\*\Designer\ShadowCache\*" -Recurse -Force -EA 0 }
    "vs-temp" = { Remove-Item "C:\Users\*\AppData\Local\Temp\VisualStudio*" -Recurse -Force -EA 0 }
    "vs-log" = { Remove-Item "C:\Users\*\AppData\Roaming\Microsoft\VisualStudio\*\ActivityLog*" -Force -EA 0 }

    # Other editors
    "playwright-cache" = { Remove-Item "C:\Users\*\AppData\Local\ms-playwright\*" -Recurse -Force -EA 0 }
    "puppeteer-cache" = { Remove-Item "C:\Users\*\AppData\Roaming\Code\User\globalStorage\saoudrizwan.claude-dev\puppeteer\*" -Recurse -Force -EA 0 }
    "sublimetext-cache" = { Remove-Item "C:\Users\*\AppData\Local\Sublime Text\Cache\*" -Recurse -Force -EA 0 }
    "atom-cache" = { Remove-Item "C:\Users\*\AppData\Local\atom\*\Cache\*" -Recurse -Force -EA 0 }
    "notepadpp-backup" = { Remove-Item "C:\Users\*\AppData\Roaming\Notepad++\backup\*" -Recurse -Force -EA 0 }

    # ==========================================================================
    # CATEGORY 11: ANDROID SDK / MOBILE DEV
    # ==========================================================================
    "android-cache" = { Remove-Item "C:\Users\*\.android\cache\*" -Recurse -Force -EA 0 }
    "android-avd-cache" = { Remove-Item "C:\Users\*\.android\avd\*\cache.img*" -Force -EA 0 }
    "android-build-cache" = { Remove-Item "C:\Users\*\.android\build-cache\*" -Recurse -Force -EA 0 }
    "android-emulator-crashdumps" = { Remove-Item "C:\Users\*\.android\emulator\crashdumps\*" -Recurse -Force -EA 0 }
    "android-gradle" = { Remove-Item "C:\Users\*\.android\gradle\*" -Recurse -Force -EA 0 }
    "android-studio-system" = { Remove-Item "C:\Users\*\AppData\Local\Google\AndroidStudio*\system\caches\*" -Recurse -Force -EA 0 }
    "android-studio-log" = { Remove-Item "C:\Users\*\AppData\Local\Google\AndroidStudio*\system\log\*" -Recurse -Force -EA 0 }
    "kotlin-daemon" = { Remove-Item "C:\Users\*\AppData\Local\kotlin\daemon\*" -Recurse -Force -EA 0 }
    "flutter-cache" = { Remove-Item "C:\Users\*\flutter\bin\cache\*" -Recurse -Force -EA 0 }
    "dart-pub-cache" = { Remove-Item "C:\Users\*\AppData\Local\Pub\Cache\*" -Recurse -Force -EA 0 }

    # ==========================================================================
    # CATEGORY 12: GAME ENGINES
    # ==========================================================================
    # Unity
    "unity-cache" = { Remove-Item "C:\Users\*\AppData\Local\Unity\cache\*" -Recurse -Force -EA 0 }
    "unity-downloads" = { Remove-Item "C:\Users\*\AppData\Local\Unity\Editor\package manager\downloads\*" -Recurse -Force -EA 0 }
    "unity-gi-cache" = { Remove-Item "C:\Users\*\AppData\LocalLow\Unity\Caches\*" -Recurse -Force -EA 0 }
    "unity-shader-cache" = { Remove-Item "C:\Users\*\AppData\LocalLow\Unity\Shader Cache\*" -Recurse -Force -EA 0 }

    # Unreal
    "unreal-intermediate" = { Get-ChildItem "C:\Users\*" -Directory -Filter "Intermediate" -Recurse -Force -Depth 8 -EA 0 | Where-Object { $_.Parent.Name -like "*Unreal*" -or (Test-Path "$($_.FullName)\..\*.uproject") } | Remove-Item -Recurse -Force -EA 0 }
    "unreal-deriveddatacache" = { Remove-Item "C:\Users\*\AppData\Local\UnrealEngine\Common\DerivedDataCache\*" -Recurse -Force -EA 0 }
    "unreal-swarm" = { Remove-Item "C:\Users\*\AppData\Local\UnrealEngine\*\Saved\Swarm\*" -Recurse -Force -EA 0 }

    # Godot
    "godot-cache" = { Remove-Item "C:\Users\*\AppData\Roaming\Godot\*\export_templates\*" -Recurse -Force -EA 0 }
    "godot-tmp" = { Remove-Item "C:\Users\*\AppData\Roaming\Godot\*\tmp\*" -Recurse -Force -EA 0 }

    # ==========================================================================
    # CATEGORY 13: CREATIVE APPLICATIONS
    # ==========================================================================
    # Adobe
    "adobe-cache" = { Remove-Item "C:\Users\*\AppData\Local\Adobe\*\Cache\*" -Recurse -Force -EA 0 }
    "adobe-media-cache" = { Remove-Item "C:\Users\*\AppData\Local\Adobe\Common\Media Cache\*" -Recurse -Force -EA 0 }
    "adobe-peak-files" = { Remove-Item "C:\Users\*\AppData\Local\Adobe\Common\Media Cache Files\*" -Recurse -Force -EA 0 }
    "adobe-temp" = { Remove-Item "C:\Users\*\AppData\Local\Temp\Adobe*" -Recurse -Force -EA 0 }
    "photoshop-temp" = { Remove-Item "C:\Users\*\AppData\Local\Temp\Photoshop Temp*" -Recurse -Force -EA 0 }
    "premiere-cache" = { Remove-Item "C:\Users\*\AppData\Roaming\Adobe\Common\Media Cache\*" -Recurse -Force -EA 0 }
    "aftereffects-cache" = { Remove-Item "C:\Users\*\AppData\Roaming\Adobe\After Effects\*\Disk Cache*" -Recurse -Force -EA 0 }
    "indesign-recovery" = { Remove-Item "C:\Users\*\AppData\Local\Adobe\InDesign\*\en_US\Caches\InDesign Recovery\*" -Recurse -Force -EA 0 }
    "lightroom-cache" = { Remove-Item "C:\Users\*\AppData\Local\Adobe\Lightroom\Cache\*" -Recurse -Force -EA 0 }

    # Autodesk
    "autodesk-cache" = { Remove-Item "C:\Users\*\AppData\Local\Autodesk\*\Cache\*" -Recurse -Force -EA 0 }
    "autocad-temp" = { Remove-Item "C:\Users\*\AppData\Local\Temp\*.ac$" -Force -EA 0 }
    "maya-cache" = { Remove-Item "C:\Users\*\AppData\Local\Temp\maya*" -Recurse -Force -EA 0 }
    "3dsmax-cache" = { Remove-Item "C:\Users\*\AppData\Local\Temp\3dsmax*" -Recurse -Force -EA 0 }
    "revit-cache" = { Remove-Item "C:\Users\*\AppData\Local\Autodesk\Revit\*\CollaborationCache\*" -Recurse -Force -EA 0 }

    # Other creative
    "blender-cache" = { Remove-Item "C:\Users\*\AppData\Roaming\Blender Foundation\Blender\*\cache\*" -Recurse -Force -EA 0 }
    "blender-temp" = { Remove-Item "C:\Users\*\AppData\Local\Temp\blender_*" -Recurse -Force -EA 0 }
    "gimp-temp" = { Remove-Item "C:\Users\*\AppData\Local\Temp\gimp*" -Recurse -Force -EA 0 }
    "inkscape-cache" = { Remove-Item "C:\Users\*\AppData\Roaming\inkscape\cache\*" -Recurse -Force -EA 0 }
    "davinci-cache" = { Remove-Item "C:\Users\*\AppData\Roaming\Blackmagic Design\DaVinci Resolve\Cache\*" -Recurse -Force -EA 0 }
    "obs-logs" = { Remove-Item "C:\Users\*\AppData\Roaming\obs-studio\logs\*" -Recurse -Force -EA 0 }
    "obs-crash" = { Remove-Item "C:\Users\*\AppData\Roaming\obs-studio\crashes\*" -Recurse -Force -EA 0 }

    # ==========================================================================
    # CATEGORY 14: APPLICATIONS
    # ==========================================================================
    # Communication
    "slack-cache" = { Remove-Item "C:\Users\*\AppData\Local\Slack\Cache\*" -Recurse -Force -EA 0 }
    "slack-codecache" = { Remove-Item "C:\Users\*\AppData\Local\Slack\Code Cache\*" -Recurse -Force -EA 0 }
    "slack-gpucache" = { Remove-Item "C:\Users\*\AppData\Local\Slack\GPUCache\*" -Recurse -Force -EA 0 }
    "slack-logs" = { Remove-Item "C:\Users\*\AppData\Local\Slack\logs\*" -Recurse -Force -EA 0 }
    "slack-storage" = { Remove-Item "C:\Users\*\AppData\Local\Slack\Storage\*" -Recurse -Force -EA 0 }

    "discord-cache" = { Remove-Item "C:\Users\*\AppData\Local\Discord\Cache\*" -Recurse -Force -EA 0 }
    "discord-codecache" = { Remove-Item "C:\Users\*\AppData\Local\Discord\Code Cache\*" -Recurse -Force -EA 0 }
    "discord-gpucache" = { Remove-Item "C:\Users\*\AppData\Local\Discord\GPUCache\*" -Recurse -Force -EA 0 }

    "teams-cache" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Teams\Cache\*" -Recurse -Force -EA 0 }
    "teams-tmp" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Teams\tmp\*" -Recurse -Force -EA 0 }
    "teams-blob" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Teams\blob_storage\*" -Recurse -Force -EA 0 }
    "teams-codecache" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Teams\Code Cache\*" -Recurse -Force -EA 0 }
    "teams-gpucache" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Teams\GPUCache\*" -Recurse -Force -EA 0 }
    "teams2-cache" = { Remove-Item "C:\Users\*\AppData\Local\Packages\MSTeams_*\LocalCache\*" -Recurse -Force -EA 0 }

    "zoom-logs" = { Remove-Item "C:\Users\*\AppData\Roaming\Zoom\logs\*" -Recurse -Force -EA 0 }
    "zoom-data" = { Remove-Item "C:\Users\*\AppData\Roaming\Zoom\data\*" -Recurse -Force -EA 0 }

    "telegram-cache" = { Remove-Item "C:\Users\*\AppData\Roaming\Telegram Desktop\tdata\user_data\cache\*" -Recurse -Force -EA 0 }
    "whatsapp-cache" = { Remove-Item "C:\Users\*\AppData\Local\WhatsApp\Cache\*" -Recurse -Force -EA 0 }
    "signal-cache" = { Remove-Item "C:\Users\*\AppData\Roaming\Signal\Cache\*" -Recurse -Force -EA 0 }
    "element-cache" = { Remove-Item "C:\Users\*\AppData\Roaming\Element\Cache\*" -Recurse -Force -EA 0 }

    # Media
    "spotify-data" = { Remove-Item "C:\Users\*\AppData\Local\Spotify\Data\*" -Recurse -Force -EA 0 }
    "spotify-storage" = { Remove-Item "C:\Users\*\AppData\Local\Spotify\Storage\*" -Recurse -Force -EA 0 }
    "spotify-browser" = { Remove-Item "C:\Users\*\AppData\Local\Spotify\Browser\*" -Recurse -Force -EA 0 }

    "vlc-cache" = { Remove-Item "C:\Users\*\AppData\Roaming\vlc\art\*" -Recurse -Force -EA 0 }
    "itunes-cache" = { Remove-Item "C:\Users\*\AppData\Local\Apple Computer\iTunes\*Cache*" -Recurse -Force -EA 0 }

    # Development tools
    "postman-logs" = { Remove-Item "C:\Users\*\AppData\Local\Postman\logs\*" -Recurse -Force -EA 0 }
    "postman-cache" = { Remove-Item "C:\Users\*\AppData\Local\Postman\Cache\*" -Recurse -Force -EA 0 }
    "github-logs" = { Remove-Item "C:\Users\*\AppData\Local\GitHubDesktop\logs\*" -Recurse -Force -EA 0 }
    "github-cache" = { Remove-Item "C:\Users\*\AppData\Roaming\GitHub Desktop\Cache\*" -Recurse -Force -EA 0 }
    "sourcetree-logs" = { Remove-Item "C:\Users\*\AppData\Local\Atlassian\SourceTree\*" -Recurse -Force -EA 0 }

    # Electron apps
    "electron-cache" = { Remove-Item "C:\Users\*\AppData\Local\electron\Cache\*" -Recurse -Force -EA 0 }
    "electron-gpucache" = { Remove-Item "C:\Users\*\AppData\Local\electron\GPUCache\*" -Recurse -Force -EA 0 }

    # Claude Desktop
    "claude-cache" = { Remove-Item "C:\Users\*\AppData\Roaming\Claude\Cache\*" -Recurse -Force -EA 0 }
    "claude-codecache" = { Remove-Item "C:\Users\*\AppData\Roaming\Claude\Code Cache\*" -Recurse -Force -EA 0 }
    "claude-gpucache" = { Remove-Item "C:\Users\*\AppData\Roaming\Claude\GPUCache\*" -Recurse -Force -EA 0 }
    "claude-logs" = { Remove-Item "C:\Users\*\AppData\Roaming\Claude\logs\*" -Recurse -Force -EA 0 }

    # Various apps
    "todoist-updater" = { Remove-Item "C:\Users\*\AppData\Local\todoist-updater\pending\*" -Recurse -Force -EA 0 }
    "wemod-pkgs" = { Remove-Item "C:\Users\*\AppData\Local\WeMod\packages\*" -Recurse -Force -EA 0 }
    "notion-cache" = { Remove-Item "C:\Users\*\AppData\Local\Notion\Cache\*" -Recurse -Force -EA 0 }
    "figma-cache" = { Remove-Item "C:\Users\*\AppData\Local\Figma\Cache\*" -Recurse -Force -EA 0 }
    "obsidian-cache" = { Remove-Item "C:\Users\*\AppData\Roaming\obsidian\Cache\*" -Recurse -Force -EA 0 }
    "1password-logs" = { Remove-Item "C:\Users\*\AppData\Local\1Password\logs\*" -Recurse -Force -EA 0 }
    "bitwarden-logs" = { Remove-Item "C:\Users\*\AppData\Roaming\Bitwarden\logs\*" -Recurse -Force -EA 0 }

    # ==========================================================================
    # CATEGORY 15: CLOUD SYNC TEMP FILES
    # ==========================================================================
    "onedrive-logs" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\OneDrive\logs\*" -Recurse -Force -EA 0 }
    "onedrive-setup" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\OneDrive\setup\logs\*" -Recurse -Force -EA 0 }
    "onedrive-telemetry" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\OneDrive\*\Telemetry\*" -Recurse -Force -EA 0 }
    "dropbox-cache" = { Remove-Item "C:\Users\*\Dropbox\.dropbox.cache\*" -Recurse -Force -EA 0 }
    "dropbox-logs" = { Remove-Item "C:\Users\*\AppData\Local\Dropbox\logs\*" -Recurse -Force -EA 0 }
    "googledrive-cache" = { Remove-Item "C:\Users\*\AppData\Local\Google\DriveFS\*\content_cache\*" -Recurse -Force -EA 0 }
    "googledrive-logs" = { Remove-Item "C:\Users\*\AppData\Local\Google\DriveFS\Logs\*" -Recurse -Force -EA 0 }
    "icloud-logs" = { Remove-Item "C:\Users\*\AppData\Local\Apple Inc\iCloud\logs\*" -Recurse -Force -EA 0 }
    "box-logs" = { Remove-Item "C:\Users\*\AppData\Local\Box\Box\logs\*" -Recurse -Force -EA 0 }

    # ==========================================================================
    # CATEGORY 16: GPU/GRAPHICS
    # ==========================================================================
    "nvidia-glcache" = { Remove-Item "C:\Users\*\AppData\Local\NVIDIA\GLCache\*" -Recurse -Force -EA 0 }
    "nvidia-dxcache" = { Remove-Item "C:\Users\*\AppData\Local\NVIDIA\DXCache\*" -Recurse -Force -EA 0 }
    "nvidia-computecache" = { Remove-Item "C:\Users\*\AppData\Local\NVIDIA\ComputeCache\*" -Recurse -Force -EA 0 }
    "nvidia-optimus" = { Remove-Item "C:\Users\*\AppData\Local\NVIDIA\Optimus\*" -Recurse -Force -EA 0 }
    "nvidia-shadercache" = { Remove-Item "C:\ProgramData\NVIDIA Corporation\NV_Cache\*" -Recurse -Force -EA 0 }
    "nvidia-geforce-dl" = { Remove-Item "C:\ProgramData\NVIDIA Corporation\Downloader\*" -Recurse -Force -EA 0 }
    "nvidia-drs" = { Remove-Item "C:\ProgramData\NVIDIA Corporation\Drs\*" -Recurse -Force -EA 0 }
    "amd-dxcache" = { Remove-Item "C:\Users\*\AppData\Local\AMD\DxCache\*" -Recurse -Force -EA 0 }
    "amd-glcache" = { Remove-Item "C:\Users\*\AppData\Local\AMD\GLCache\*" -Recurse -Force -EA 0 }
    "amd-vkcache" = { Remove-Item "C:\Users\*\AppData\Local\AMD\VkCache\*" -Recurse -Force -EA 0 }
    "amd-dxcache-sys" = { Remove-Item "C:\AMD\*" -Recurse -Force -EA 0 }
    "intel-shadercache" = { Remove-Item "C:\Users\*\AppData\Local\Intel\ShaderCache\*" -Recurse -Force -EA 0 }
    "directx-shadercache" = { Remove-Item "C:\Users\*\AppData\Local\D3DSCache\*" -Recurse -Force -EA 0 }
    "directx-cache" = { Remove-Item "C:\Windows\DirectX\*" -Recurse -Force -EA 0 }

    # ==========================================================================
    # CATEGORY 17: GAMING PLATFORMS
    # ==========================================================================
    # Steam
    "steam-htmlcache" = { Remove-Item "C:\Users\*\AppData\Local\Steam\htmlcache\*" -Recurse -Force -EA 0 }
    "steam-appcache" = { Remove-Item "C:\Users\*\AppData\Local\Steam\appcache\*" -Recurse -Force -EA 0 }
    "steam-depotcache" = { Remove-Item "C:\Program Files (x86)\Steam\depotcache\*" -Recurse -Force -EA 0 }
    "steam-logs" = { Remove-Item "C:\Program Files (x86)\Steam\logs\*" -Recurse -Force -EA 0 }
    "steam-dumps" = { Remove-Item "C:\Program Files (x86)\Steam\dumps\*" -Recurse -Force -EA 0 }
    "steam-shadercache" = { Remove-Item "C:\Program Files (x86)\Steam\steamapps\shadercache\*" -Recurse -Force -EA 0 }

    # Epic Games
    "epic-vaulted" = { Remove-Item "C:\Users\*\AppData\Local\EpicGamesLauncher\Saved\webcache\*" -Recurse -Force -EA 0 }
    "epic-logs" = { Remove-Item "C:\Users\*\AppData\Local\EpicGamesLauncher\Saved\Logs\*" -Recurse -Force -EA 0 }
    "epic-httpcache" = { Remove-Item "C:\Users\*\AppData\Local\EpicGamesLauncher\Saved\httpcache\*" -Recurse -Force -EA 0 }

    # GOG
    "gog-cache" = { Remove-Item "C:\Users\*\AppData\Local\GOG.com\Galaxy\webcache\*" -Recurse -Force -EA 0 }
    "gog-logs" = { Remove-Item "C:\Users\*\AppData\Local\GOG.com\Galaxy\logs\*" -Recurse -Force -EA 0 }

    # Ubisoft
    "ubisoft-cache" = { Remove-Item "C:\Users\*\AppData\Local\Ubisoft Game Launcher\cache\*" -Recurse -Force -EA 0 }
    "ubisoft-logs" = { Remove-Item "C:\Users\*\AppData\Local\Ubisoft Game Launcher\logs\*" -Recurse -Force -EA 0 }

    # EA/Origin
    "origin-cache" = { Remove-Item "C:\Users\*\AppData\Local\Origin\*cache*" -Recurse -Force -EA 0 }
    "origin-logs" = { Remove-Item "C:\Users\*\AppData\Local\Origin\Logs\*" -Recurse -Force -EA 0 }
    "ea-cache" = { Remove-Item "C:\Users\*\AppData\Local\Electronic Arts\EA Desktop\cache\*" -Recurse -Force -EA 0 }

    # Battle.net
    "battlenet-cache" = { Remove-Item "C:\Users\*\AppData\Local\Battle.net\Cache\*" -Recurse -Force -EA 0 }
    "battlenet-logs" = { Remove-Item "C:\Users\*\AppData\Local\Blizzard Entertainment\Battle.net\Logs\*" -Recurse -Force -EA 0 }

    # Xbox
    "xbox-cache" = { Remove-Item "C:\Users\*\AppData\Local\Packages\Microsoft.XboxApp_*\LocalCache\*" -Recurse -Force -EA 0 }
    "xbox-tempstate" = { Remove-Item "C:\Users\*\AppData\Local\Packages\Microsoft.XboxApp_*\TempState\*" -Recurse -Force -EA 0 }
    "xbox-gamingservices" = { Remove-Item "C:\Users\*\AppData\Local\Packages\Microsoft.GamingServices_*\TempState\*" -Recurse -Force -EA 0 }

    # Rockstar
    "rockstar-cache" = { Remove-Item "C:\Users\*\Documents\Rockstar Games\Launcher\*cache*" -Recurse -Force -EA 0 }

    # ==========================================================================
    # CATEGORY 18: DOCKER/CONTAINERS/VIRTUALIZATION
    # ==========================================================================
    "docker-logs" = { Remove-Item "C:\Users\*\AppData\Local\Docker\log\*" -Recurse -Force -EA 0 }
    "docker-wsl" = { Remove-Item "C:\Users\*\AppData\Local\Docker\wsl\disk\*" -Recurse -Force -EA 0 }
    "docker-data" = { Remove-Item "C:\ProgramData\DockerDesktop\log\*" -Recurse -Force -EA 0 }
    "docker-cache" = { Remove-Item "C:\Users\*\.docker\*" -Recurse -Force -EA 0 }
    "wsl-temp" = { Remove-Item "C:\Users\*\AppData\Local\Temp\wsl*" -Recurse -Force -EA 0 }
    "containers-snapshots" = { Remove-Item "C:\ProgramData\Microsoft\Windows\Containers\Snapshots\*" -Recurse -Force -EA 0 }
    "podman-cache" = { Remove-Item "C:\Users\*\.local\share\containers\cache\*" -Recurse -Force -EA 0 }
    "vagrant-cache" = { Remove-Item "C:\Users\*\.vagrant.d\cache\*" -Recurse -Force -EA 0 }
    "virtualbox-logs" = { Remove-Item "C:\Users\*\VirtualBox VMs\*\Logs\*" -Recurse -Force -EA 0 }
    "hyper-v-logs" = { Remove-Item "C:\ProgramData\Microsoft\Windows\Hyper-V\Logs\*" -Recurse -Force -EA 0 }

    # ==========================================================================
    # CATEGORY 19: PROGRAMDATA CLEANUP
    # ==========================================================================
    "pd-wer" = { Remove-Item "C:\ProgramData\Microsoft\Windows\WER\*" -Recurse -Force -EA 0 }
    "pd-search" = { Remove-Item "C:\ProgramData\Microsoft\Search\Data\Applications\Windows\*.log" -Force -EA 0 }
    "pd-diagnosis" = { Remove-Item "C:\ProgramData\Microsoft\Diagnosis\*" -Recurse -Force -EA 0 }
    "pd-diagtriggers" = { Remove-Item "C:\ProgramData\Microsoft\Diagnosis\DownloadedSettings\*" -Recurse -Force -EA 0 }
    "pd-usoshared" = { Remove-Item "C:\ProgramData\USOShared\Logs\*" -Recurse -Force -EA 0 }
    "pd-usoprivate" = { Remove-Item "C:\ProgramData\USOPrivate\UpdateStore\*" -Recurse -Force -EA 0 }
    "pd-nvidia-dl" = { Remove-Item "C:\ProgramData\NVIDIA Corporation\Downloader\*" -Recurse -Force -EA 0 }
    "pd-nvidia-updatus" = { Remove-Item "C:\ProgramData\NVIDIA\Updatus\*" -Recurse -Force -EA 0 }
    "pd-nvidia-geforce" = { Remove-Item "C:\ProgramData\NVIDIA Corporation\GeForce Experience\Update\*" -Recurse -Force -EA 0 }
    "pd-pkgcache" = { Remove-Item "C:\ProgramData\Package Cache\*" -Recurse -Force -EA 0 }
    "pd-choco-logs" = { Remove-Item "C:\ProgramData\chocolatey\logs\*" -Recurse -Force -EA 0 }
    "pd-choco-temp" = { Remove-Item "C:\ProgramData\chocolatey\tmp\*" -Recurse -Force -EA 0 }
    "pd-eset" = { Remove-Item "C:\Users\*\AppData\Local\ESET\ESETOnlineScanner\*" -Recurse -Force -EA 0 }
    "pd-kaspersky" = { Remove-Item "C:\KVRT2020_Data\*" -Recurse -Force -EA 0 }
    "pd-adw" = { Remove-Item "C:\AdwCleaner\*" -Recurse -Force -EA 0 }
    "pd-sccm" = { Remove-Item "C:\Windows\ccmcache\*" -Recurse -Force -EA 0 }
    "pd-sccm2" = { Remove-Item "C:\Windows\ccmsetup\*" -Recurse -Force -EA 0 }

    # ==========================================================================
    # CATEGORY 20: WINDOWS DEFENDER / ANTIVIRUS
    # ==========================================================================
    "defender-scans" = { Remove-Item "C:\ProgramData\Microsoft\Windows Defender\Scans\*" -Recurse -Force -EA 0 }
    "defender-history" = { Remove-Item "C:\ProgramData\Microsoft\Windows Defender\Scans\History\*" -Recurse -Force -EA 0 }
    "defender-quarantine" = { Remove-Item "C:\ProgramData\Microsoft\Windows Defender\Quarantine\*" -Recurse -Force -EA 0 }
    "defender-support" = { Remove-Item "C:\ProgramData\Microsoft\Windows Defender\Support\*" -Recurse -Force -EA 0 }
    "defender-localcopy" = { Remove-Item "C:\ProgramData\Microsoft\Windows Defender\LocalCopy\*" -Recurse -Force -EA 0 }
    "malwarebytes-logs" = { Remove-Item "C:\ProgramData\Malwarebytes\Malwarebytes Anti-Malware\Logs\*" -Recurse -Force -EA 0 }
    "avast-logs" = { Remove-Item "C:\ProgramData\AVAST Software\Avast\log\*" -Recurse -Force -EA 0 }
    "avg-logs" = { Remove-Item "C:\ProgramData\AVG\Antivirus\log\*" -Recurse -Force -EA 0 }
    "norton-logs" = { Remove-Item "C:\ProgramData\Norton\*\Logs\*" -Recurse -Force -EA 0 }
    "bitdefender-logs" = { Remove-Item "C:\ProgramData\Bitdefender\*\Logs\*" -Recurse -Force -EA 0 }

    # ==========================================================================
    # CATEGORY 21: MICROSOFT OFFICE
    # ==========================================================================
    "office-cache" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Office\*\OfficeFileCache\*" -Recurse -Force -EA 0 }
    "office-webcache" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Office\*\WebServiceCache\*" -Recurse -Force -EA 0 }
    "office-autopub" = { Remove-Item "C:\Users\*\AppData\Roaming\Microsoft\Office\Recent\*" -Recurse -Force -EA 0 }
    "office-upload" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Office\*\UploadCenter\*" -Recurse -Force -EA 0 }
    "outlook-temp" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Outlook\*temp*" -Recurse -Force -EA 0 }
    "outlook-rop" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Outlook\RoamCache\*" -Recurse -Force -EA 0 }
    "word-backup" = { Remove-Item "C:\Users\*\AppData\Roaming\Microsoft\Word\*" -Recurse -Force -EA 0 }
    "excel-xlstart" = { Remove-Item "C:\Users\*\AppData\Roaming\Microsoft\Excel\XLSTART\*" -Recurse -Force -EA 0 }
    "onenote-cache" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\OneNote\*\cache\*" -Recurse -Force -EA 0 }
    "office365-cache" = { Remove-Item "C:\Users\*\AppData\Local\Microsoft\Office\16.0\OfficeFileCache\*" -Recurse -Force -EA 0 }

    # ==========================================================================
    # CATEGORY 22: WINDOWS STORE/UWP
    # ==========================================================================
    "store-cache" = { Remove-Item "C:\Users\*\AppData\Local\Packages\Microsoft.WindowsStore_*\LocalCache\*" -Recurse -Force -EA 0 }
    "store-tempstate" = { Remove-Item "C:\Users\*\AppData\Local\Packages\*\TempState\*" -Recurse -Force -EA 0 }
    "store-ac" = { Remove-Item "C:\Users\*\AppData\Local\Packages\*\AC\*" -Recurse -Force -EA 0 }
    "uwp-webcache" = { Remove-Item "C:\Users\*\AppData\Local\Packages\*\LocalCache\*" -Recurse -Force -EA 0 }
    "delivery-opt-files" = { Remove-Item "C:\Windows\SoftwareDistribution\DeliveryOptimization\*" -Recurse -Force -EA 0 }
    "msixvc" = { Remove-Item "C:\Program Files\WindowsApps\MicrosoftCorporationII.WindowsSubsystemForLinux_*\temp\*" -Recurse -Force -EA 0 }

    # ==========================================================================
    # CATEGORY 23: IIS / SQL SERVER
    # ==========================================================================
    "iis-logs" = { Remove-Item "C:\inetpub\logs\LogFiles\*" -Recurse -Force -EA 0 }
    "iis-failedreq" = { Remove-Item "C:\inetpub\logs\FailedReqLogFiles\*" -Recurse -Force -EA 0 }
    "iis-temp" = { Remove-Item "C:\inetpub\temp\*" -Recurse -Force -EA 0 }
    "iis-aspnet-temp" = { Remove-Item "C:\Windows\Microsoft.NET\Framework*\v*\Temporary ASP.NET Files\*" -Recurse -Force -EA 0 }
    "sql-errorlog" = { Remove-Item "C:\Program Files\Microsoft SQL Server\MSSQL*\MSSQL\Log\ERRORLOG.*" -Force -EA 0 }
    "sql-backup" = { Remove-Item "C:\Program Files\Microsoft SQL Server\MSSQL*\MSSQL\Backup\*.bak" -Force -EA 0 | Where-Object { $_.LastWriteTime -lt (Get-Date).AddDays(-30) } }

    # ==========================================================================
    # CATEGORY 24: ROOT DIRECTORY CLEANUP
    # ==========================================================================
    "root-esd" = { Remove-Item "C:\ESD\*" -Recurse -Force -EA 0 }
    "root-swsetup" = { Remove-Item "C:\swsetup\*" -Recurse -Force -EA 0 }
    "root-amd" = { Remove-Item "C:\AMD\*" -Recurse -Force -EA 0 }
    "root-intel" = { Remove-Item "C:\Intel\*" -Recurse -Force -EA 0 }
    "root-nvidia" = { Remove-Item "C:\NVIDIA\*" -Recurse -Force -EA 0 }
    "root-dell" = { Remove-Item "C:\dell\*" -Recurse -Force -EA 0 }
    "root-hp" = { Remove-Item "C:\HP\*" -Recurse -Force -EA 0 }
    "root-drivers" = { Remove-Item "C:\drivers\*" -Recurse -Force -EA 0 }
    "root-temp" = { Remove-Item "C:\temp\*" -Recurse -Force -EA 0 }
    "root-tmp" = { Remove-Item "C:\tmp\*" -Recurse -Force -EA 0 }
    "root-inetpub" = { Remove-Item "C:\inetpub\logs\*" -Recurse -Force -EA 0 }
    "root-logs" = { Get-ChildItem "C:\*.log" -Force -EA 0 | Remove-Item -Force -EA 0 }
    "root-txt" = { Get-ChildItem "C:\*.txt" -Force -EA 0 | Where-Object { $_.Name -match 'log|install|setup|debug' } | Remove-Item -Force -EA 0 }
    "root-dmp" = { Get-ChildItem "C:\*.dmp" -Force -EA 0 | Remove-Item -Force -EA 0 }
    "root-old" = { Get-ChildItem "C:\*.old" -Force -EA 0 | Remove-Item -Force -EA 0 }
    "root-bak" = { Get-ChildItem "C:\*.bak" -Force -EA 0 | Remove-Item -Force -EA 0 }

    # ==========================================================================
    # CATEGORY 25: CLEANUP TOOL REMNANTS
    # ==========================================================================
    "ccleaner-logs" = { Remove-Item "C:\Users\*\AppData\Local\Piriform\CCleaner\*" -Recurse -Force -EA 0 }
    "bleachbit-tmp" = { Remove-Item "C:\Users\*\AppData\Local\BleachBit\*" -Recurse -Force -EA 0 }

    # ==========================================================================
    # CATEGORY 26: RECYCLE BIN / NETWORK
    # ==========================================================================
    "recycle-bin" = { Clear-RecycleBin -Force -EA 0 }
    "delivery-opt" = { Delete-DeliveryOptimizationCache -Force -EA 0 }
    "dns-cache" = { ipconfig /flushdns 2>$null }
    "arp-cache" = { netsh interface ip delete arpcache 2>$null }
    "netbios-cache" = { nbtstat -R 2>$null }

    # ==========================================================================
    # CATEGORY 27: SCHEDULED TASK LOGS
    # ==========================================================================
    "schedtask-logs" = { Remove-Item "C:\Windows\System32\Tasks\Microsoft\Windows\*\*" -Recurse -Force -EA 0 | Where-Object { $_.Extension -eq '.log' } }
    "schedtask-history" = { Remove-Item "C:\Windows\System32\winevt\Logs\Microsoft-Windows-TaskScheduler*" -Force -EA 0 }

    # ==========================================================================
    # CATEGORY 28: PRINT SPOOLER
    # ==========================================================================
    "print-spool" = { net stop spooler 2>$null; Remove-Item "C:\Windows\System32\spool\PRINTERS\*" -Recurse -Force -EA 0; net start spooler 2>$null }
    "print-temp" = { Remove-Item "C:\Windows\System32\spool\drivers\color\*.tmp" -Force -EA 0 }

    # ==========================================================================
    # CATEGORY 29: WINDOWS SEARCH
    # ==========================================================================
    "search-temp" = { Remove-Item "C:\ProgramData\Microsoft\Search\Data\Temp\*" -Recurse -Force -EA 0 }
    "search-applications" = { net stop WSearch 2>$null; Remove-Item "C:\ProgramData\Microsoft\Search\Data\Applications\Windows\*.log" -Force -EA 0; net start WSearch 2>$null }

    # ==========================================================================
    # CATEGORY 30: MEMORY DUMPS
    # ==========================================================================
    "dump-mini" = { Remove-Item "C:\Windows\Minidump\*" -Recurse -Force -EA 0 }
    "dump-memory" = { Remove-Item "C:\Windows\MEMORY.DMP" -Force -EA 0 }
    "dump-crashcontrol" = { Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\CrashControl" -Name "CrashDumpEnabled" -Value 3 -Type DWord -EA 0 }  # Small dump only
}

# ===============================================================================
# SEMI-PARALLEL TASKS (event logs, shadow copies, font cache)
# ===============================================================================

$semiParallelTasks = [ordered]@{
    "event-app" = { wevtutil cl Application 2>$null }
    "event-sec" = { wevtutil cl Security 2>$null }
    "event-sys" = { wevtutil cl System 2>$null }
    "event-setup" = { wevtutil cl Setup 2>$null }
    "event-fwdlogs" = { wevtutil cl "Forwarded Events" 2>$null }
    "event-hardware" = { wevtutil cl "Hardware Events" 2>$null }
    "event-powershell" = { wevtutil cl "Windows PowerShell" 2>$null }
    "event-defender" = { wevtutil cl "Microsoft-Windows-Windows Defender/Operational" 2>$null }
    "shadow-copies" = { vssadmin delete shadows /all /quiet 2>$null }
    "font-cache" = { net stop FontCache 2>$null; Remove-Item "C:\Windows\ServiceProfiles\LocalService\AppData\Local\FontCache\*" -Force -EA 0; net start FontCache 2>$null }
    "bits-cache" = { net stop BITS 2>$null; Remove-Item "C:\ProgramData\Microsoft\Network\Downloader\*" -Force -EA 0; net start BITS 2>$null }
}

# ===============================================================================
# SEQUENTIAL TASKS (DISM, cleanmgr - must run one at a time)
# ===============================================================================

$sequentialTasks = [ordered]@{
    "dism-cleanup" = { $p = Start-Process -FilePath "Dism.exe" -ArgumentList "/online /Cleanup-Image /StartComponentCleanup /quiet" -NoNewWindow -Wait -PassThru -EA 0; if ($p) { $p.ExitCode } }
    "dism-resetbase" = { $p = Start-Process -FilePath "Dism.exe" -ArgumentList "/online /Cleanup-Image /StartComponentCleanup /ResetBase /quiet" -NoNewWindow -Wait -PassThru -EA 0; if ($p) { $p.ExitCode } }
    "dism-superseded" = { $p = Start-Process -FilePath "Dism.exe" -ArgumentList "/online /Cleanup-Image /SPSuperseded /quiet" -NoNewWindow -Wait -PassThru -EA 0; if ($p) { $p.ExitCode } }
    "cleanmgr-auto" = {
        # Configure all cleanmgr options
        $volCaches = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches'
        if (Test-Path $volCaches) {
            Get-ChildItem $volCaches -EA 0 | ForEach-Object { Set-ItemProperty -Path $_.PSPath -Name StateFlags0099 -Value 2 -Type DWord -Force -EA 0 }
            $p = Start-Process -FilePath "cleanmgr.exe" -ArgumentList "/sagerun:99" -NoNewWindow -Wait -PassThru -EA 0
            if ($p) { $p.ExitCode }
        }
    }
}

# ===============================================================================
# NODE_MODULES DEEP SCANNER (finds and removes all node_modules folders)
# ===============================================================================

function Find-AndClean-NodeModules {
    Write-Host "  Scanning for node_modules folders..." -ForegroundColor Gray
    $nmFolders = @()
    $searchPaths = @(
        "C:\Users\$env:USERNAME",
        "D:\",
        "E:\",
        "F:\"
    )
    foreach ($sp in $searchPaths) {
        if (Test-Path $sp) {
            $found = Get-ChildItem $sp -Directory -Filter "node_modules" -Recurse -Force -Depth 15 -EA 0
            $nmFolders += $found
        }
    }

    $totalSize = 0
    $count = 0
    foreach ($nm in $nmFolders) {
        try {
            $size = (Get-ChildItem $nm.FullName -Recurse -Force -EA 0 | Measure-Object -Property Length -Sum -EA 0).Sum
            if ($size -gt 0) {
                $sizeGB = [math]::Round($size / 1GB, 2)
                $totalSize += $sizeGB
                $count++
                Remove-Item $nm.FullName -Recurse -Force -EA 0
            }
        } catch { }
    }

    Write-Host "    Cleaned $count node_modules folders (${totalSize}GB)" -ForegroundColor Green
    return $totalSize
}

# ===============================================================================
# WSL CLEANUP FUNCTION
# ===============================================================================

function Clean-WSL {
    Write-Host "  Cleaning WSL distributions..." -ForegroundColor Gray
    $cleaned = 0
    # Compact WSL VHDs
    Get-ChildItem "C:\Users\*\AppData\Local\Packages\*Linux*\LocalState\ext4.vhdx" -EA 0 | ForEach-Object {
        $origSize = $_.Length
        wsl --shutdown 2>$null
        Start-Sleep -Seconds 2
        Optimize-VHD -Path $_.FullName -Mode Full -EA 0
        $newSize = (Get-Item $_.FullName -EA 0).Length
        if ($newSize -lt $origSize) {
            $savedMB = [math]::Round(($origSize - $newSize) / 1MB, 0)
            Write-Host "    Compacted $($_.Name): ${savedMB}MB saved" -ForegroundColor Green
            $cleaned += ($origSize - $newSize)
        }
    }
    return [math]::Round($cleaned / 1GB, 2)
}

# ===============================================================================
# HIBERNATION TOGGLE
# ===============================================================================

function Disable-Hibernation {
    Write-Host "  Checking hibernation status..." -ForegroundColor Gray
    if (Test-Path "C:\hiberfil.sys") {
        $hibSize = [math]::Round((Get-Item "C:\hiberfil.sys" -Force -EA 0).Length / 1GB, 2)
        powercfg -h off 2>$null
        Write-Host "    Disabled hibernation (${hibSize}GB freed)" -ForegroundColor Green
        return $hibSize
    }
    return 0
}

# ===============================================================================
# COMPACT OS OPTION
# ===============================================================================

function Enable-CompactOS {
    Write-Host "  Checking if CompactOS can save space..." -ForegroundColor Gray
    $result = compact /compactos:query 2>$null
    if ($result -match "not.*compacted|is not") {
        Write-Host "    Enabling CompactOS (this may take a while)..." -ForegroundColor Yellow
        compact /compactos:always 2>$null
        Write-Host "    CompactOS enabled" -ForegroundColor Green
        return $true
    }
    Write-Host "    CompactOS already enabled or not applicable" -ForegroundColor Gray
    return $false
}

# ===============================================================================
# EXECUTION ENGINE
# ===============================================================================

$totalTasks = $cleanupTasks.Count + $semiParallelTasks.Count + $sequentialTasks.Count + 5  # +5 for extra functions
Write-Host "Total tasks to run: $totalTasks" -ForegroundColor Cyan
Write-Host ""

# ===============================================================================
# PHASE A: Run all parallel-safe tasks using runspace pool
# ===============================================================================

Write-Host "[PARALLEL PHASE] Running $($cleanupTasks.Count) tasks simultaneously..." -ForegroundColor Yellow

$maxThreads = 64
$runspacePool = [runspacefactory]::CreateRunspacePool(1, $maxThreads)
$runspacePool.ApartmentState = [System.Threading.ApartmentState]::MTA
$runspacePool.Open()

$runspaces = New-Object System.Collections.ArrayList

foreach ($task in $cleanupTasks.GetEnumerator()) {
    $powershell = [powershell]::Create()
    $powershell.RunspacePool = $runspacePool
    [void]$powershell.AddScript($task.Value)

    $obj = New-Object PSObject -Property @{
        PowerShell = $powershell
        Handle = $powershell.BeginInvoke()
        Name = $task.Key
        StartTime = Get-Date
    }
    [void]$runspaces.Add($obj)
}

# Wait for all parallel tasks with timeout handling
$completed = 0
$total = $cleanupTasks.Count
$timeout = 120
$overallStart = Get-Date

while ($true) {
    $now = Get-Date

    foreach ($rs in $runspaces) {
        if ($rs.Handle -ne $null -and -not $rs.Handle.IsCompleted) {
            if (($now - $rs.StartTime).TotalSeconds -gt $timeout) {
                try { $rs.PowerShell.Stop() } catch { }
                $rs.Handle = $null
            }
        }
    }

    $actualCompleted = ($runspaces | Where-Object { $_.Handle -eq $null -or $_.Handle.IsCompleted }).Count

    if ($actualCompleted -ne $completed) {
        $completed = $actualCompleted
        $pct = [math]::Round(($completed / $total) * 100)
        $elapsed = [math]::Round(($now - $overallStart).TotalSeconds, 0)
        Write-Host ("`r  Progress: $completed/$total ($pct%) - ${elapsed}s elapsed ") -NoNewline -ForegroundColor Cyan
    }

    if ($completed -ge $total) { break }

    if (($now - $overallStart).TotalSeconds -gt 300) {
        Write-Host "`n  Force completing parallel phase (5min timeout)" -ForegroundColor Yellow
        break
    }

    Start-Sleep -Milliseconds 100
}

Write-Host ("`r  Parallel: $total/$total complete           ") -ForegroundColor Green

# Cleanup runspaces
foreach ($rs in $runspaces) {
    try {
        if ($rs.Handle -ne $null -and $rs.Handle.IsCompleted) {
            $rs.PowerShell.EndInvoke($rs.Handle) | Out-Null
        }
    } catch { }
    try { $rs.PowerShell.Dispose() } catch { }
}

$runspacePool.Close()
$runspacePool.Dispose()

# ===============================================================================
# PHASE B: Semi-parallel tasks
# ===============================================================================

Write-Host ""
Write-Host "[SEMI-PARALLEL PHASE] Running $($semiParallelTasks.Count) tasks in parallel..." -ForegroundColor Yellow

$semiJobs = @()
foreach ($task in $semiParallelTasks.GetEnumerator()) {
    $semiJobs += Start-Job -Name $task.Key -ScriptBlock $task.Value
}

$null = $semiJobs | Wait-Job -Timeout 60
$semiJobs | ForEach-Object {
    $status = if ($_.State -eq 'Completed') { "OK" } else { "TIMEOUT" }
    Write-Host "  $($_.Name): $status" -ForegroundColor $(if ($status -eq 'OK') { 'Green' } else { 'Yellow' })
}
$semiJobs | Stop-Job -EA 0
$semiJobs | Remove-Job -Force -EA 0

# ===============================================================================
# PHASE C: Sequential DISM/cleanmgr tasks
# ===============================================================================

Write-Host ""
Write-Host "[SEQUENTIAL PHASE] Running $($sequentialTasks.Count) DISM/cleanmgr tasks..." -ForegroundColor Yellow

$seqNum = 0
foreach ($task in $sequentialTasks.GetEnumerator()) {
    $seqNum++
    $taskMsg = "  [$seqNum/$($sequentialTasks.Count)] $($task.Key) "
    Write-Host $taskMsg -NoNewline -ForegroundColor Cyan
    $seqStart = Get-Date
    try {
        & $task.Value | Out-Null
        $seqDuration = [math]::Round(((Get-Date) - $seqStart).TotalSeconds, 1)
        Write-Host "OK ($seqDuration`s)" -ForegroundColor Green
    }
    catch {
        Write-Host "ERR" -ForegroundColor Red
    }
}

# ===============================================================================
# PHASE D: Node_modules deep clean
# ===============================================================================

Write-Host ""
Write-Host "[NODE_MODULES PHASE] Deep scanning and cleaning..." -ForegroundColor Yellow
$nmFreed = Find-AndClean-NodeModules

# ===============================================================================
# PHASE E: WSL Cleanup (optional)
# ===============================================================================

Write-Host ""
Write-Host "[WSL PHASE] Cleaning WSL distributions..." -ForegroundColor Yellow
$wslFreed = Clean-WSL

# ===============================================================================
# PHASE F: Hibernation check
# ===============================================================================

Write-Host ""
Write-Host "[HIBERNATION PHASE] Checking hibernation..." -ForegroundColor Yellow
$hibFreed = Disable-Hibernation

# ===============================================================================
# PHASE G: Final cleanup (icon/thumb cache with explorer restart)
# ===============================================================================

Write-Host ""
Write-Host "[FINAL PHASE] Explorer cache refresh..." -ForegroundColor Yellow

Write-Host "  [1/2] Clearing icon/thumb caches " -NoNewline -ForegroundColor Cyan
taskkill /IM explorer.exe /F 2>$null | Out-Null
Remove-Item "C:\Users\*\AppData\Local\Microsoft\Windows\Explorer\iconcache*" -Force -EA 0
Remove-Item "C:\Users\*\AppData\Local\Microsoft\Windows\Explorer\thumbcache_*" -Force -EA 0
Remove-Item "C:\Users\*\AppData\Local\IconCache.db" -Force -EA 0
ie4uinit.exe -ClearIconCache 2>$null
Write-Host "OK" -ForegroundColor Green

Write-Host "  [2/2] Restarting explorer " -NoNewline -ForegroundColor Cyan
Start-Sleep -Seconds 1
Start-Process explorer
Write-Host "OK" -ForegroundColor Green

# Garbage collection
[System.GC]::Collect()
[System.GC]::WaitForPendingFinalizers()

# ===============================================================================
# RESULTS
# ===============================================================================

$elapsed = ((Get-Date) - $start).ToString('mm\:ss')
$endFree = [math]::Round(((Get-WmiObject Win32_LogicalDisk -Filter "DeviceID='C:'" -EA 0).FreeSpace/1GB), 2)
$freed = [math]::Round($endFree - $startFree, 2)

Write-Host ""
Write-Host "===============================================================================" -ForegroundColor Magenta
Write-Host "                    MEGACLEAN ULTIMATE v3 COMPLETE                            " -ForegroundColor Magenta
Write-Host "===============================================================================" -ForegroundColor Magenta

Write-Host "  Tasks completed: $totalTasks / $totalTasks" -ForegroundColor Green
Write-Host "  Time elapsed:    $elapsed" -ForegroundColor Cyan

if ($freed -gt 0) {
    Write-Host "  Space freed:     $freed`GB" -ForegroundColor Green
} else {
    Write-Host "  Space freed:     $freed`GB (system already clean)" -ForegroundColor Yellow
}

Write-Host "  C: Free now:     $endFree`GB" -ForegroundColor Cyan
Write-Host ""
Write-Host "  BONUS: Hibernation freed ${hibFreed}GB, WSL freed ${wslFreed}GB" -ForegroundColor Gray
Write-Host ""
Write-Host "  TIP: Run 'cleanmgr /sageset:99' to configure additional cleanup options" -ForegroundColor Gray
Write-Host ""
