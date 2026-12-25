$ErrorActionPreference = "Stop"

$backup = "C:\OneDrive-Registry-Backup-$(Get-Date -Format yyyyMMdd-HHmmss)"

New-Item -ItemType Directory -Path $backup | Out-Null

# Backup registry
reg.exe export "HKLM\SOFTWARE\Microsoft\OneDrive" "$backup\OneDrive64.reg" /y
if ($LASTEXITCODE -ne 0) { throw "Backup failed" }

reg.exe export "HKLM\SOFTWARE\WOW6432Node\Microsoft\OneDrive" "$backup\OneDrive32.reg" /y
if ($LASTEXITCODE -ne 0) { throw "Backup failed" }

# Remove leftover version information
$keys = @(
    "HKLM:\SOFTWARE\Microsoft\OneDrive"
    "HKLM:\SOFTWARE\WOW6432Node\Microsoft\OneDrive"
)

foreach ($key in $keys) {
    $version = (Get-ItemProperty $key).Version

    if ($version -eq "26.218.1108.0006") {
        Remove-ItemProperty -Path $key -Name Version
        Write-Host "Removed version from $key" -ForegroundColor Green
    }
}

Write-Host "Backup saved to $backup" -ForegroundColor Cyan
Write-Host "Cleanup completed" -ForegroundColor Green