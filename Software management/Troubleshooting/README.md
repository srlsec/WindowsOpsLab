### Remove MS365 (Run as Administrator)
```
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/srlsec/WindowsOpsLab/main/Software%20management/Configuration%20scripts/Remove-M365Safely.ps1))) -Execute
```

### Clean OneDrive (Run as Administrator)
Makes changes immediately, after backing up the registry keys. There is no preview.
```
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/srlsec/WindowsOpsLab/main/Software%20management/Configuration%20scripts/clean-onedrive.ps1)))
```
