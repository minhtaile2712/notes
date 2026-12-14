---
title: terminal
---

# Terminal

## Windows Terminal

Ctrl+Shift+n : create new window
Ctrl+Shift+t : create new tab
Alt+Shift+d : create new pane (auto)
Alt+Shift+\+ : create new vertical pane (to the right)
Alt+Shift+\- : create new horizontal pane (to the bottom)
Ctrl+Shift+w : close pane/tab/window

## PowerShell

- Multiline with \`.
- List env vars: `ls env:`. Access an env var: `$Env:USERPROFILE`.
- List vars: `gv`. Access a var: `$PROFILE`.
- Get alias: `gal -d Get-Alias`. Solve alias: `gal gal`.
- Expandable string with "". Verbatim string with ''.
- Current user profile file path: `$PROFILE`.
- Run command then access property in result: `(pwd).Path`.
- Copy to clipboard: `scb my-string`.
- Command history:
  - File Explorer: `%APPDATA%\Microsoft\Windows\PowerShell\PSReadLine`.
  - PowerShell: `$Env:APPDATA\Microsoft\Windows\PowerShell\PSReadLine`.
- Remove package (Windows PowerShell only):
  `Get-AppxPackage *PowerShell*`,
  `Remove-AppxPackage Microsoft.PowerShell_7.6.0.0_x64__8wekyb3d8bbwe`.
- Resolve DNS name: `Resolve-DnsName www.google.com`.
- Flush DNS cache: `ipconfig /flushdns`.
- Download file:

```ps1
$ProgressPreference = 'SilentlyContinue' # Needed on Windows PowerShell
iwr dl.ff.io.vn/chrome.exe -out chrome.exe
$ProgressPreference = 'Continue' # Needed on Windows PowerShell
```

Todos:

```pwsh
# Create Powershell profile
if (!(Test-Path $PROFILE)) { ni -f $PROFILE }

# Make tab completion behave like Bash
Set-PSReadlineKeyHandler -Key Tab -Function Complete

# Change execution policy, open PS as Admin and run:
Set-ExecutionPolicy RemoteSigned
```
