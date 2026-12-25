# WindowsOpsLab 🪟

A practical collection of **Windows scripts, commands, notes, troubleshooting guides, and hands-on labs** for system administration, networking, security, and automation.

## 🎯 Purpose

**WindowsOpsLab** is a personal Windows operations knowledge base designed to document practical work with Windows systems.

It covers:

* 🪟 [System administration](System%20administration/README.md)
* 💻 PowerShell scripting
* 🌐 Networking
* 🔐 Windows security
* 📦 [Software management](Software%20management/README.md)
* ⚙️ Windows services & processes
* 💾 Storage & NTFS
* 👤 Users & permissions
* 🔧 Troubleshooting
  

## ⚠️ Disclaimer

The scripts and commands in this repository are intended for **learning, system administration, testing, and authorized environments**.

Always understand what a script does before executing it, especially when running PowerShell as Administrator or changing the registry, services or network configuration.

## 📚 Philosophy

> Learn → Practice → Automate → Document

WindowsOpsLab focuses on **practical Windows operations**, not just memorizing commands.

## 📌 Status

🚧 **Actively maintained and continuously updated.**

New commands, scripts, notes, troubleshooting solutions, and labs will be added over time.

---

**WindowsOpsLab — Learn Windows. Build Systems. Automate Operations.**

# PowerShell Scripts for Sys Admins

### Allow insecure guest logons (Run as Administrator)
> ⚠️ Weakens file-sharing security. Use only on a trusted network, for old NAS devices or shares that need it.

```
Set-SmbClientConfiguration -EnableInsecureGuestLogons $true -Force
Set-SmbClientConfiguration -RequireSecuritySignature $false -Force
Set-SmbServerConfiguration -RequireSecuritySignature $false -Force
```

### Check Windows License
```
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/WindowsOpsLab/main/System%20administration/Scripts/activation-check.ps1").Content
```
### Remove MS365 (Run as Administrator)
```
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/srlsec/WindowsOpsLab/main/Software%20management/Configuration%20scripts/Remove-M365Safely.ps1))) -Execute
```

### Clean OneDrive (Run as Administrator)
Makes changes immediately, after backing up the registry keys. There is no preview.
```
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/srlsec/WindowsOpsLab/main/Software%20management/Configuration%20scripts/clean-onedrive.ps1)))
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
