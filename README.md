# WindowsOpsLab 🪟

A practical collection of **Windows scripts, commands, notes, troubleshooting guides, and hands-on labs** for system administration, networking, security, and automation.

## 🎯 Purpose

**WindowsOpsLab** is a personal Windows operations knowledge base designed to document practical work with Windows systems.

It covers:

* 🪟 [System administration](System%20administration/README.md)
* 💻 PowerShell scripting
* 🌐 [Networking](Networking/README.md)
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
