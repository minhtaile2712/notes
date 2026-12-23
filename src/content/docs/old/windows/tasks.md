---
title: tasks
---

# Windows tasks

C:\Users\User1\AppData\Local\Packages\Microsoft.Windows.ContentDeliveryManager_cw5n1h2txyewy\LocalState\Assets

## Useful commands

```sh
# Active Windows
irm https://get.activated.win | iex

# Use Windows 10 context menu style (cmd.exe)
reg add HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32 /ve /d "" /f

# Disable Hibernate (admin)
powercfg -h off

# Get ISO8601 Date time
Get-Date -UFormat "%Y-%m-%dT%TZ"

# Shut down immediately
shutdown /s /t 0

# Restart immediately
shutdown /r /t 0

# Get file hash or get file checksum
$(Get-FileHash .\kubectl.exe).Hash
CertUtil -hashfile kubectl.exe SHA256

# Open TPM Management
tpm.msc

# Open Disk Management
diskmgmt.msc # dskm

# Save Windows Spotlight wallpapers
C:\Users\User1\AppData\Local\Packages\Microsoft.Windows.ContentDeliveryManager_cw5n1h2txyewy\LocalState\Assets

# Windows 10 LTSC
C:\Users\User1\AppData\Roaming\Microsoft\Windows\Themes
(Get-ItemProperty 'HKCU:\Control Panel\Desktop').Wallpaper
# C:\Users\User1\AppData\Local\Packages\MicrosoftWindows.Client.CBS_cw5n1h2txyewy\LocalCache\Microsoft\IrisService

# Get Windows iso version by run this in admin terminal
dism /Get-WimInfo /WimFile:F:\sources\install.wim
dism /Get-WimInfo /WimFile:F:\sources\install.wim /Index:6
```

## Download Windows

Keyword: Windows disk images, Windows images, Windows isos

```
en-us_windows_11_iot_enterprise_ltsc_2024_x64_dvd_f6b14814.iso
4f59662a96fc1da48c1b415d6c369d08af55ddd64e8f1c84e0166d9e50405d7a
Windows 11 Enterprise LTSC
Windows 11 IoT Enterprise LTSC
Windows 11 IoT Enterprise Subscription LTSC

en-us_windows_10_iot_enterprise_ltsc_2021_x64_dvd_257ad90f.iso
2c23bc8b95a9314f15ebff881dcbea49651f52a96a0327d7aaf523aa66043765
Windows 10 Enterprise LTSC
Windows 10 IoT Enterprise LTSC

Microsoft Store
wsreset -i # PowerShell as admin

App Installer
https://apps.microsoft.com/detail/9nblggh4nns1
```

## Install Windows

- For Win11, when creating 1st part:
  - current ver: enter n MB, create n MB part.
  - previous ver: enter n MB, create n-217 MB part
    => enter n+217 e.g. 65754 (64\*1024 + 1 + 217).
- On reinstalling, Win11 current ver installer always create Recovery part
  => use previous ver instead.
- 2026 Windows 11 Pro (Business iso) requires Internet.
- Skip login: `Set up for work or school` > `Sign-in options` > `Domain join instead`.
- Win10 updated: 23.5GB, Win11 updated: 27.2GB (+3.7).
- Win11 install EFI to wrong disk.

## Enable ping

Start > Search for: Advanced Security
On left panel, select Inbound Rules
Enable: File and Printer Sharing (Echo Request - ICMPv4-In) (Profile: Private, Public)

## Disable driver auto update

GPEDIT---> Computer Config---> Admin. Temp---> Windows Comp---> Windows Update---> Manage updates offered from Windows Update--- Do not include drivers with windows update double click then select Enable.

## Prevent auto restart

```
gpedit.msc (Run Group Policy Editor) Computer configuration > Administrative Templates > Windows Components > Windows Update

Configure Automatic Updates

Enabled

2 - Notify for download and auto install

It will not update until you manually search for updates in Windows Settings
```

## Networking

```sh
# show interfaces
netsh interface ipv4 show interfaces

# ???
Get-NetIPAddress -IPAddress 127.0.0.1

# show port usage
netstat -aon

# set up proxies
netsh int ipv4 reset
netsh interface portproxy show all
netsh interface portproxy add v4tov4 listenport=4000 listenaddress=0.0.0.0 connectport=4000 connectaddress=192.168.101.100

# delete
netsh interface portproxy delete v4tov4 listenport=5000 listenaddress=0.0.0.0
```
