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

### Back up and clone a Windows PC with Rescuezilla

**You need**
* Pendrive 1: 8 GB or more, for the bootable Rescuezilla USB
* Pendrive 2: 64 GB, 128 GB or 256 GB depending on your data size, for the backup

**Before you start**
* If BitLocker or device encryption is on, save the recovery key, then turn encryption off and wait for decryption to finish. Check with `manage-bde -status`.
* Turn off hibernation and Fast Startup: `powercfg /hibernate off`
* Shut Windows down fully: `shutdown /s /t 0`

**Create the backup**
1. Download the ISO from [rescuezilla.com](https://rescuezilla.com/) and write it to pendrive 1 with Rufus.
2. Boot from pendrive 1 and select **Backup**.
3. Select the internal SSD or HDD.
4. Select all partitions, including EFI, Microsoft Reserved (if listed), Windows (C:) and Recovery.
5. Select pendrive 2 as the destination.
6. Name the backup, for example `Windows-Master-OS`, and start it.
7. When it finishes, use **Verify** to check the image.

**Restore to another PC**

> ⚠️ This erases the target disk. Copy off anything you need first. The target disk should be the same size as the original or larger.

1. Connect both pendrives and boot from pendrive 1.
2. Select **Restore**, then the pendrive holding the backup, then `Windows-Master-OS`.
3. Select the new PC's internal SSD and all partitions.
4. Confirm and start the restore.
5. Shut down, remove both pendrives and start the PC normally.
6. Run Windows Update to get missing drivers, rename the PC, and check activation. A Windows licence may not carry over to different hardware.
