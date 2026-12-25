# WindowsOpsLab 🐧

A practical collection of **Windows scripts, commands, notes, troubleshooting guides, and hands-on labs** for system administration, networking, security, and automation.

## 🎯 Purpose

**WindowsOpsLab** is a personal Linux operations knowledge base designed to document practical work with Linux systems.

It covers:

* 🐧 [System administration](System%20administration/README.md)
* 💻 Bash & shell scripting
* 🌐 [Networking](Networking/README.md)
* 🔐 Linux security
* 📦 [Package management](Package%20management/README.md)
* ⚙️ System services & processes
* 💾 Storage & filesystems
* 👤 [Users & permissions](Users%20%26%20permissions/README.md)
* 🔑 SSH & remote administration
* 🐳 [Docker & containers](Package%20management/README.md#install-docker)
* 🔧 Troubleshooting
* 🤖 Automation
* 🧪 Practical labs
  
### Install Basic Tools
```
sudo apt install traceroute putty iputils-ping net-tools -y
sudo apt install linssid -y 
```

### Run DWService
```
https://site009.dwservice.net/app/agent/4/installer/dwagent.sh

Open downloads folder > right click to open terminal
chmod +X dwagent.sh
./dwagent.sh
```

## ⚠️ Disclaimer

The scripts and commands in this repository are intended for **learning, system administration, testing, and authorized environments**.

Always understand what a script does before executing it, especially when running commands with `sudo` or modifying system/network configuration.

## 📚 Philosophy

> Learn → Practice → Automate → Document

WindowsOpsLab focuses on **practical Windows operations**, not just memorizing commands.

## 📌 Status

🚧 **Actively maintained and continuously updated.**

New commands, scripts, notes, troubleshooting solutions, and labs will be added over time.

---

**WindowsOpsLab — Learn Windows. Build Systems. Automate Operations.**






# Powershell Scripts for Sys Admins
### Powershell policy execution bypass
```
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser 
```
### Check System Info
```
Min
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/powershell-scripts/refs/heads/main/scripts/sysinfo-min.ps1").Content
Max
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/powershell-scripts/refs/heads/main/systeminfo.ps1").Content
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/powershell-scripts/refs/heads/main/systeminfo.ps1" -UseBasicParsing).Content
```
### Clear Caches 
```
irm https://raw.githubusercontent.com/srlsec/powershell-scripts/main/scripts/Clear-Caches.ps1 | iex
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/srlsec/powershell-scripts/main/scripts/Clear-Caches.ps1))) -Preview -All
```
### Optimize Memory
```
irm https://raw.githubusercontent.com/srlsec/powershell-scripts/main/scripts/Optimize-Memory.ps1 | iex
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/srlsec/powershell-scripts/main/scripts/Optimize-Memory.ps1))) -ClearClipboard
```
### Free DiskSpace
```
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/srlsec/powershell-scripts/main/scripts/Free-DiskSpace.ps1))) -DiskCleanup -ComponentCleanup
```
### Activate Windows / Office
```
irm https://get.activated.win | iex
```
### Allow insecure guest logons (Powershell run as administrator)
```
Set-SmbClientConfiguration -EnableInsecureGuestLogons $true -Force
Set-SmbClientConfiguration -RequireSecuritySignature $false -Force
Set-SmbServerConfiguration -RequireSecuritySignature $false -Force
```
### Install MS365
```
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/powershell-scripts/refs/heads/main/scripts/Install-MS365.ps1").Content
```

### Install AnyDesk
```
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/powershell-scripts/refs/heads/main/scripts/Install-AnyDesk.ps1").Content
```

### Install UltraViewer
```
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/powershell-scripts/refs/heads/main/scripts/Install-UltraViewer.ps1").Content
```

### Install Rustdesk
```
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/powershell-scripts/refs/heads/main/scripts/Install-RustDesk.ps1").Content
```

### Install TeamViewer
```
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/powershell-scripts/refs/heads/main/scripts/Install-TeamViewer.ps1").Content
```

### Install Quick Heal Internet Security Essentials
```
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/powershell-scripts/refs/heads/main/scripts/Install-QuickHeal.ps1").Content
```

### Install Google Chrome
```
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/powershell-scripts/refs/heads/main/scripts/Install-Chrome.ps1").Content
```

### Install Brave
```
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/powershell-scripts/refs/heads/main/scripts/Install-Brave.ps1").Content
```

### Install Firefox Browser
```
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/powershell-scripts/refs/heads/main/scripts/Install-Firefox.ps1").Content
```

### Install Avast Free Antivirus
```
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/powershell-scripts/refs/heads/main/scripts/Install-Avast.ps1").Content
```

### Install Termius
```
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/powershell-scripts/refs/heads/main/scripts/Install-Termius.ps1").Content
```

### Download Adobe Acrobat Reader DC 2019 
```
https://mega.nz/file/0XxkwZza#wPUfE4lAoAsw9tn_0yvqgOwU2jVC8z0os91LP5-B3ks
```

### Download Anydesk 5.0.2 
```
https://mega.nz/file/cSgFDbQA#Tj_Z-kuCVlJ3gTnAgQzd6QAdBiPBAGi41r4y1bkhrvM
```
### Download Termius Horizontal Tabs
```
https://mega.nz/file/xL40mYzR#SqnzyOMaepm8yPozbZ0GFfBcJyDToxuoY7WxT0WJ9G4
```
### Download MS Office 2019
```
https://mega.nz/file/AawWAJLa#3ta2qQT3T9do6JW9tEps3xEsadB25rMy_WA0LWLymJg
```
### Check Windows License
```
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/powershell-scripts/refs/heads/main/scripts/activation-check.ps1").Content
```
### Remove MS365 (Run as Administrator)
```
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/srlsec/powershell-scripts/refs/heads/main/scripts/Remove-M365Safely.ps1))) -Execute
```

### Clean OneDrive (Run as Administrator)
```
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/srlsec/powershell-scripts/refs/heads/main/scripts/clean-onedrive.ps1))) -Execute
```

```
1. Requirements
---------------
Pendrive 1 — Rescuezilla bootable USB
Pendrive 2 — OS backup storage
64 GB, 128 GB or 256 GB, depending on your OS data size.
8 GB or more for booting Rescuezilla.

2. Create backup from the original laptop
-------------------------------------------
Download Rescuezilla ISO and create a bootable pendrive using Rufus.
https://rescuezilla.com/?utm_source=chatgpt.com

Step 1: Boot Rescuezilla and select Backup.
Step 2: Select the laptop's internal SSD or HDD.
Step 3: Select all partitions, including EFI and root.
Step 4: Select your second pendrive as the backup destination.
Step 5: Enter a backup name, such as Ubuntu-Master-OS, and start the backup.
After completion, use the Verify option to check the backup image.

3. Restore to another laptop
------------------------------
Connect both pendrives to the new laptop.
1. Boot from the Rescuezilla pendrive.
2. Select Restore.
3. Select the pendrive containing the backup.
4. Select Ubuntu-Master-OS.
5. Select the new laptop's internal SSD.
6. Select all partitions.
7. Confirm and start restoration.
8. Shut down and remove both pendrives.
9. Start the laptop normally.
```
