<#
.SYNOPSIS
    Removes the Microsoft 365 desktop apps from a Windows PC while protecting personal data.
.DESCRIPTION
    Backs up Office settings, runs Microsoft's own uninstaller, then clears leftover
    sign-in and licence data.

    Never deletes documents, Outlook data files (.pst/.ost), signatures or templates.
    Never closes an Office app that could hold unsaved work: it stops and asks you to.
    Leaves other Office products alone (Office 2016/2019/2021/2024, Visio, Project),
    as well as OneDrive, Teams and the new Outlook app.

    The backup is saved to <user profile>\M365-Backup-<date>-<time>. Outlook data files
    can be very large, so they are left in place and not copied.

    Exit code is 0 on success and 1 if it was blocked, cancelled or something failed.
.PARAMETER Execute
    If omitted, runs in Dry-Run (Preview) mode.
.EXAMPLE
    .\Remove-M365Safely.ps1
.EXAMPLE
    .\Remove-M365Safely.ps1 -Execute
#>

param(
    [switch]$Execute
)

$ErrorActionPreference = "Stop"
$DryRun = -not $Execute
$script:Failures = 0

$uninstallRoots = @(
    "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall",
    "HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall"
)
$officeUserKey = "HKCU:\Software\Microsoft\Office"
$programRoots = @(
    "$env:PROGRAMFILES\Microsoft Office\root",
    "${env:ProgramFiles(x86)}\Microsoft Office\root"
)

function Write-Failure([string]$Message) {
    $script:Failures++
    Write-Host "    -> FAILED: $Message" -ForegroundColor Red
}

# Lists installed Office products. Only subscription products have IDs starting with O365.
function Get-OfficeProduct {
    foreach ($key in (Get-ChildItem -Path $uninstallRoots -ErrorAction SilentlyContinue)) {
        $command = [string]$key.GetValue("UninstallString")
        $isM365 = $false
        if ($command -match 'OfficeClickToRun\.exe.*productstoremove=(\S+)') {
            $isM365 = -not ($Matches[1] -split '[|,]' | Where-Object { $_ -notlike "O365*" })
        } elseif ($key.PSChildName -notmatch '^Office\d\d\.') { continue }
        [pscustomobject]@{
            Name    = $key.GetValue("DisplayName")
            KeyPath = $key.PSPath
            Command = $command
            IsM365  = $isM365
        }
    }
}

# Counts files without opening them. Links are not followed.
function Get-FileCount([string]$Path) {
    $count = 0
    $pending = New-Object 'System.Collections.Generic.Stack[string]'
    $pending.Push($Path)
    while ($pending.Count) {
        foreach ($item in (Get-ChildItem -LiteralPath $pending.Pop() -Force -ErrorAction SilentlyContinue)) {
            if (-not $item.PSIsContainer) { $count++ }
            elseif (-not $item.LinkType) { $pending.Push($item.FullName) }
        }
    }
    $count
}

# ==========================================
# 0. ADMIN AND USER CHECK
# ==========================================
$identity = [Security.Principal.WindowsIdentity]::GetCurrent()
$isAdmin = ([Security.Principal.WindowsPrincipal]$identity).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    Write-Host "[ERROR] Please run PowerShell as Administrator." -ForegroundColor Red
    exit 1
}

Write-Host "`n=====================================================" -ForegroundColor Cyan
Write-Host " Microsoft 365 Removal (Personal Data Protected)" -ForegroundColor Cyan
Write-Host " Mode: $(if ($DryRun) {'PREVIEW (Dry Run)'} else {'EXECUTE (Remove)'})" -ForegroundColor $(if ($DryRun) {'Yellow'} else {'Red'})
Write-Host " User: $($identity.Name)" -ForegroundColor Cyan
Write-Host "=====================================================`n" -ForegroundColor Cyan

$blocked = $false

# The owner of explorer.exe in this session is the person signed in to the desktop.
$desktopSid = $null
try {
    $sessionId = (Get-Process -Id $PID).SessionId
    $explorer = Get-CimInstance Win32_Process -Filter "Name='explorer.exe' AND SessionId=$sessionId" | Select-Object -First 1
    if ($explorer) { $desktopSid = (Invoke-CimMethod -InputObject $explorer -MethodName GetOwnerSid).Sid }
} catch { }
if (-not $desktopSid) {
    Write-Host "[WARNING] Could not tell who is signed in. Settings will be backed up for $($identity.Name) only." -ForegroundColor Yellow
} elseif ($desktopSid -ne $identity.User.Value) {
    Write-Host "[BLOCKED] This is running as $($identity.Name), but someone else is signed in to the desktop." -ForegroundColor Red
    Write-Host "          Their settings would not be backed up. Give their account admin rights temporarily and run it from there." -ForegroundColor Red
    $blocked = $true
}

# ==========================================
# 1. FIND MICROSOFT 365
# ==========================================
Write-Host "--- [1/6] Finding Microsoft 365 ---" -ForegroundColor Green
$products = @(Get-OfficeProduct)
$m365 = @($products | Where-Object { $_.IsM365 })
foreach ($p in $products) {
    if ($p.IsM365) { Write-Host "  Will remove: $($p.Name)" -ForegroundColor Yellow }
    else { Write-Host "  Will keep:   $($p.Name)" }
}
if (-not $m365) {
    Write-Host "`nMicrosoft 365 desktop apps are not installed. Nothing to do." -ForegroundColor Green
    exit 0
}

# ==========================================
# 2. CHECK FOR OPEN OFFICE APPS
# ==========================================
Write-Host "`n--- [2/6] Checking for Open Office Apps ---" -ForegroundColor Green
$appNames = "WINWORD", "EXCEL", "POWERPNT", "OUTLOOK", "ONENOTE", "MSACCESS", "MSPUB", "VISIO", "WINPROJ", "lync"
function Get-OpenOfficeApp { @(Get-Process -Name $appNames -ErrorAction SilentlyContinue) }
$open = Get-OpenOfficeApp
if ($open) {
    Write-Host "  [BLOCKED] Save your work and close: $(($open.Name | Sort-Object -Unique) -join ', ')" -ForegroundColor Red
    $blocked = $true
} else { Write-Host "  None open." }

# ==========================================
# 3. CHECK PERSONAL DATA
# ==========================================
Write-Host "`n--- [3/6] Checking Personal Data ---" -ForegroundColor Green
$watched = @("Desktop", "MyDocuments", "MyPictures" | ForEach-Object { [Environment]::GetFolderPath($_) })
$watched += "$env:USERPROFILE\Downloads"
$watched += "$env:LOCALAPPDATA\Microsoft\Outlook"
$watched += "$env:APPDATA\Microsoft\Signatures"
$watched += "$env:APPDATA\Microsoft\Templates"
$before = @{}
foreach ($folder in ($watched | Where-Object { $_ -and (Test-Path -LiteralPath $_) } | Sort-Object -Unique)) {
    $before[$folder] = Get-FileCount $folder
    Write-Host "  $folder ($($before[$folder]) files)"
}
Write-Host "  Before removing, check that:" -ForegroundColor Yellow
Write-Host "   - Outlook's Outbox is empty and OneNote has finished syncing" -ForegroundColor Yellow
Write-Host "   - you know the Microsoft 365 sign-in, in case you reinstall" -ForegroundColor Yellow

if ($blocked -and -not $DryRun) {
    Write-Host "`nStopped. Nothing was changed." -ForegroundColor Red
    exit 1
}
if (-not $DryRun) {
    if ((Read-Host "`nType REMOVE to uninstall Microsoft 365") -cne "REMOVE") {
        Write-Host "Cancelled. Nothing was changed." -ForegroundColor Yellow
        exit 1
    }
}

# ==========================================
# 4. BACK UP SETTINGS
# ==========================================
Write-Host "`n--- [4/6] Backing Up Office Settings ---" -ForegroundColor Green
$backup = "$env:USERPROFILE\M365-Backup-$(Get-Date -Format yyyyMMdd-HHmmss)"
$backupFolders = @(
    "$env:APPDATA\Microsoft\Signatures",
    "$env:APPDATA\Microsoft\Templates",
    "$env:APPDATA\Microsoft\UProof",                  # custom dictionaries
    "$env:APPDATA\Microsoft\AddIns",
    "$env:APPDATA\Microsoft\Word",                    # AutoRecover and startup files
    "$env:APPDATA\Microsoft\Excel",
    "$env:APPDATA\Microsoft\PowerPoint",
    "$env:APPDATA\Microsoft\Outlook",
    "$env:LOCALAPPDATA\Microsoft\Office\UnsavedFiles",
    "$env:LOCALAPPDATA\Microsoft\Outlook\RoamCache",  # address auto-complete
    "$env:LOCALAPPDATA\Microsoft\OneNote\16.0\Backup"
)
# Startup add-ins and macros that people place inside the program folder
$backupFolders += $programRoots | ForEach-Object { "$_\Office16\XLSTART"; "$_\Office16\STARTUP" }

try {
    if (-not $DryRun) { $null = New-Item -ItemType Directory -Path $backup }
    $number = 0
    foreach ($folder in $backupFolders) {
        if (-not (Test-Path -LiteralPath $folder)) { continue }
        $count = Get-FileCount $folder
        if (-not $count) { continue }
        $number++
        Write-Host "  $folder ($count files)"
        if (-not $DryRun) {
            $target = "{0}\{1:00}-{2}" -f $backup, $number, (Split-Path $folder -Leaf)
            Copy-Item -LiteralPath $folder -Destination $target -Recurse -Force
            if ((Get-FileCount $target) -lt $count) { throw "Backup of $folder is incomplete." }
        }
    }
    if (Test-Path $officeUserKey) {
        Write-Host "  $officeUserKey (settings and Outlook profiles)"
        if (-not $DryRun) {
            $null = reg.exe export ($officeUserKey -replace ':\\', '\') "$backup\Office-Settings.reg" /y
            if ($LASTEXITCODE -ne 0) { throw "Could not back up $officeUserKey" }
        }
    }
    if ($DryRun) { Write-Host "  Would save to $backup" }
    else { Write-Host "  Saved to $backup" -ForegroundColor Cyan }
} catch {
    Write-Failure $_.Exception.Message
    Write-Host "`nStopped. Microsoft 365 was not changed." -ForegroundColor Red
    exit 1
}

# ==========================================
# 5. RUN MICROSOFT'S UNINSTALLER
# ==========================================
Write-Host "`n--- [5/6] Uninstalling Microsoft 365 ---" -ForegroundColor Green
foreach ($p in $m365) {
    Write-Host "  $($p.Name)"
    if ($DryRun) { continue }
    try {
        if ($p.Command -notmatch '^"?(.+?OfficeClickToRun\.exe)"?\s+(.+)$') { throw "Uninstall command not understood: $($p.Command)" }
        $exe = $Matches[1]
        # forceappshutdown=False: fail rather than close an app that has unsaved work
        $arguments = "$($Matches[2]) DisplayLevel=False forceappshutdown=False"
        if (Get-OpenOfficeApp) { throw "An Office app was opened. Close it and run this again." }

        # Only the OneNote tray icon, which holds no unsaved work
        Get-Process -Name ONENOTEM -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue

        Write-Host "    Working. This can take 10 minutes or more; do not turn off the PC..."
        $proc = Start-Process -FilePath $exe -ArgumentList $arguments -PassThru
        $null = $proc.Handle   # without this, PowerShell 5.1 loses the exit code
        if (-not $proc.WaitForExit(3600000)) { throw "Uninstaller still running after 60 minutes." }

        # The work can carry on in a background service, so success means the product
        # is really gone from the installed list.
        $waitSeconds = if ($proc.ExitCode -eq 0) { 900 } else { 15 }
        $deadline = (Get-Date).AddSeconds($waitSeconds)
        while ((Test-Path -LiteralPath $p.KeyPath) -and (Get-Date) -lt $deadline) { Start-Sleep -Seconds 3 }
        if (Test-Path -LiteralPath $p.KeyPath) { throw "Still installed (uninstaller exit code $($proc.ExitCode))." }
        Write-Host "    -> Done" -ForegroundColor DarkGray
    } catch {
        Write-Failure $_.Exception.Message
    }
}

# Sign-in and licence data is shared between Office versions, so only clear it when
# the uninstall worked and no other Office product is left.
$others = @($products | Where-Object { -not $_.IsM365 })
$leftovers = @(
    "$officeUserKey\16.0\Common\Identity",
    "$officeUserKey\16.0\Common\Licensing",
    "$env:LOCALAPPDATA\Microsoft\Office\Licenses",
    "$env:LOCALAPPDATA\Microsoft\Office\16.0\Licensing"
) + $programRoots
if ($others) {
    Write-Host "  Shared sign-in and licence data kept, because other Office products are installed."
} elseif ($script:Failures) {
    Write-Host "  Leftovers not touched, because the uninstall did not finish." -ForegroundColor Yellow
} else {
    foreach ($path in $leftovers) {
        if (-not (Test-Path -LiteralPath $path)) { continue }
        Write-Host "  Leftover: $path"
        if ($DryRun) { continue }
        try {
            Remove-Item -LiteralPath $path -Recurse -Force
            Write-Host "    -> Done" -ForegroundColor DarkGray
        } catch {
            # Harmless, and a second run would not find Microsoft 365, so just say what is left
            Write-Host "    -> Partly removed (in use). Delete it by hand after a reboot." -ForegroundColor Yellow
        }
    }
}

# ==========================================
# 6. PERSONAL DATA VERIFICATION
# ==========================================
Write-Host "`n--- [6/6] Verifying Personal Data ---" -ForegroundColor Green
if ($DryRun) {
    Write-Host "  Skipped in preview (nothing was changed)."
} else {
    foreach ($folder in ($before.Keys | Sort-Object)) {
        $now = Get-FileCount $folder
        if ($now -lt $before[$folder]) {
            Write-Host "  [CHECK] $folder had $($before[$folder]) files, now $now" -ForegroundColor Red
            $script:Failures++
        } else {
            Write-Host "  [OK] $folder ($now files)" -ForegroundColor Green
        }
    }
}

Write-Host "`n=====================================================" -ForegroundColor Cyan
if ($DryRun) {
    Write-Host " Preview complete. Nothing was changed." -ForegroundColor Yellow
    if ($blocked) { Write-Host " -Execute would be BLOCKED. See the messages above." -ForegroundColor Red }
    else { Write-Host " Run with -Execute to remove." -ForegroundColor Yellow }
} else {
    if ($script:Failures) {
        Write-Host " Finished with $($script:Failures) problem(s). See the red lines above." -ForegroundColor Red
        Write-Host " Reboot and run again. If it still fails, use Microsoft's Get Help app to uninstall Office." -ForegroundColor Gray
    } else {
        Write-Host " Microsoft 365 removed. No personal files are missing." -ForegroundColor Green
        Write-Host " Reboot to finish cleanup." -ForegroundColor Gray
    }
    Write-Host " Settings backup: $backup" -ForegroundColor Gray
}
Write-Host "=====================================================" -ForegroundColor Cyan

if ($script:Failures -or $blocked) { exit 1 }
exit 0
