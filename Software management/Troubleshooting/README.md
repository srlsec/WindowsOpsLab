### Remove MS365 (Run as Administrator)
```
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/srlsec/WindowsOpsLab/main/Software%20management/Troubleshooting/Scripts/Remove-M365Safely.ps1))) -Execute
```

### Clean OneDrive (Run as Administrator)
Makes changes immediately, after backing up the registry keys. There is no preview.
```
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/srlsec/WindowsOpsLab/main/Software%20management/Troubleshooting/Scripts/clean-onedrive.ps1)))
```

### Reset AnyDesk settings (Run as Administrator)
Close AnyDesk first. The old settings are moved to a backup folder in `C:\ProgramData`.
```
irm https://raw.githubusercontent.com/srlsec/WindowsOpsLab/main/Software%20management/Troubleshooting/Scripts/reset-anydesk.ps1 | iex
```
