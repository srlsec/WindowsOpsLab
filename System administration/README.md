### Powershell policy execution bypass
```
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser 
```
### Check System Info
```
Min
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/WindowsOpsLab/main/System%20administration/Scripts/sysinfo-min.ps1").Content
Max
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/WindowsOpsLab/main/System%20administration/Scripts/systeminfo.ps1").Content
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/WindowsOpsLab/main/System%20administration/Scripts/systeminfo.ps1" -UseBasicParsing).Content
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
### Activate Windows / Office
```
irm https://get.activated.win | iex
```
