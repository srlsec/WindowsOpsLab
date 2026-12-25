### Powershell policy execution bypass
```
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser 
```
### Check System Info
Short report:
```
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/WindowsOpsLab/main/System%20administration/Scripts/sysinfo-min.ps1").Content
```
Full report:
```
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/WindowsOpsLab/main/System%20administration/Scripts/systeminfo.ps1").Content
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/WindowsOpsLab/main/System%20administration/Scripts/systeminfo.ps1" -UseBasicParsing).Content
```
Detailed hardware profile:
```
irm https://raw.githubusercontent.com/srlsec/WindowsOpsLab/main/System%20administration/Scripts/check-system-info.ps1 | iex
```
### Check Windows License
```
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/WindowsOpsLab/main/System%20administration/Scripts/activation-check.ps1").Content
```

### Clear Caches 
```
irm https://raw.githubusercontent.com/srlsec/WindowsOpsLab/main/System%20administration/Scripts/Clear-Caches.ps1 | iex
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/srlsec/WindowsOpsLab/main/System%20administration/Scripts/Clear-Caches.ps1))) -Preview -All
```
### Optimize Memory
```
irm https://raw.githubusercontent.com/srlsec/WindowsOpsLab/main/System%20administration/Scripts/Optimize-Memory.ps1 | iex
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/srlsec/WindowsOpsLab/main/System%20administration/Scripts/Optimize-Memory.ps1))) -ClearClipboard
```
### Free DiskSpace
```
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/srlsec/WindowsOpsLab/main/System%20administration/Scripts/Free-DiskSpace.ps1))) -DiskCleanup -ComponentCleanup
```
### Optimize Windows (Run as Administrator)
> ⚠️ No preview and no undo. It clears all event logs, empties the Recycle Bin, and disables Windows Search and TCP auto-tuning. Read the script first.

```
irm https://raw.githubusercontent.com/srlsec/WindowsOpsLab/main/System%20administration/Scripts/optimize-windows.ps1 | iex
```
### Activate Windows / Office
```
irm https://get.activated.win | iex
```
