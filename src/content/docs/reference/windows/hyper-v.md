---
title: hyper-v
---

# Hyper-V

Keywords: hyperv

## Facts

- VM connected to `Default Switch` can be resolved by `hostname.mshome.net`.
- `Quick Create` downloads file at
  https://partner-images.canonical.com/hyper-v/desktop/jammy/release/current/
  to `%LOCALAPPDATA%\Temp\<SHA256SUM>.zip`
- `eb6b904aa40f7214bdeade25e7b189db8c25a021b711677c1049d61867ff20cf` is 22.04
- `774ca63101dc421c1dabd68f4cb89ad11374ca4cbd8ecc337429281ffd8cbad0` is 20.04

Locations:

- `C:\ProgramData\Microsoft\Windows\Hyper-V\"Virtual Machines"`
- `C:\ProgramData\Microsoft\Windows\"Virtual Hard Disks"`

Related links:

- https://github.com/natethegreat44/hypervquickcreate
- https://github.com/canonical/ubuntu-desktop-hyper-v/blob/master/HyperVGallery/Ubuntu-24.04.xml

## tasks

### Remove dangling VM entries

- `Stop Service`
- Go to `C:\ProgramData\Microsoft\Windows\Hyper-V\Virtual Machines Cache`, remove the entries
- `Start Service`.

### Import VM

- `Copy the virtual machine` > `Store the virtual machine in a different location`.
- Create a new folder, e.g. `C:\Users\User1\VMs\vm-w10`, choose it for both `Virtual machine configuration folder`, `Checkpoint store` and `Smart Paging folder`.
- Create `Virtual Hard Disks` folder inside folder above, choose it for `Choose Storage Folders` step.

### Use same VM on two PC

On one PC, Hyper-V > `Stop Service`. Eject the drive.
On other PC, insert the drive. `Import Virtual Machine...` > `Register the virtual machine in-place`.
When finished, Hyper-V > `Stop Service`. Eject the drive.
Go back to first PC, insert the drive. Run as admin `sc.exe start vmms`

### Enable Enhanced session

For ubuntu-hyperv.vhdx

```pwsh
Set-VM -Name "ubuntu2404" -EnhancedSessionTransportType HvSocket
```

For Debian

```sh
sudo apt update && sudo apt install xrdp xorgxrdp

sudo nano /etc/xrdp/xrdp.ini
# Update lines as follow
port=vsock://-1:3389 tcp://:3389 # Enable both Enhanced session and RDP
security_layer=rdp
crypt_level=none
bitmap_compression=false

sudo nano /etc/xrdp/startwm.sh
# Insert this under commented area
export GNOME_SHELL_SESSION_MODE=debian
export XDG_CURRENT_DESKTOP=debian:GNOME
# Then reload and reboot
sudo systemctl daemon-reload
```

### Fix network error after host reboot

`Automatic Stop Action` > `Shut down the guest operating system`

### Zoom (Scaling)

Run: `%APPDATA%\Microsoft\Windows\Hyper-V\Client\1.0\vmconnect.config`

### Shrink VHD

```sh
# Inside Debian VM, run this:
sudo fstrim -av # persist
```

```pwsh
# Then on Windows host, run this as admin
Optimize-VHD -Path .\ext4.vhdx -Mode full
```

### Show the connection bar

Ctrl + Alt + Home

### Unlock directory

Open Start > `Resource Monitor`, choose `CPU` tab.
At section `Processes`, check `Image` box to select all.
At section `Associated Handles`, search for the locked directory.
Choose `Stop Service` at Hyper-V Manager right click context menu on desktop.
Start the `Virtual Machine Management Service` again: `sc.exe start vmms`.

### Frame rate is limited to 30 FPS in Remote Desktop

https://learn.microsoft.com/en-us/troubleshoot/windows-server/remote/frame-rate-limited-to-30-fps

```pwsh
# At target (remote), run:
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Terminal Server\WinStations" /v DWMFRAMEINTERVAL /t REG_DWORD /d 15 /f
```

### Enable nested virtualization

```sh
Set-VMProcessor -VMName vm-pve -ExposeVirtualizationExtensions $true

# Allow Proxmox to use the default Bridged mode (many MACs, many IPs)
# Otherwise, Proxmox can only use Routed mode (one MAC, many IPs)
# or Masquerading (NAT) mode (one MAC, one IPs)
Get-VMNetworkAdapter -VMName vm-pve | Set-VMNetworkAdapter -MacAddressSpoofing On
```

### Get MAC, IP address of all VMs

Get-VM | Select -ExpandProperty NetworkAdapters | Select VMName, SwitchName, MacAddress, IPAddresses

### Set up NAT network for VMs

```pwsh
# On host
New-VMSwitch -Name "NAT Switch" -SwitchType Internal
# Get-NetAdapter
New-NetIPAddress -IPAddress 192.168.217.1 -PrefixLength 24 -InterfaceAlias "vEthernet (NAT Switch)"
#New-NetIPAddress -IPAddress 192.168.217.1 -PrefixLength 24 -InterfaceIndex 70

New-NetNat -Name "NAT Network" -InternalIPInterfaceAddressPrefix "192.168.217.0/24"

# Make the VM to use the switch `VmNAT` created above
# From inside the VM
New-NetIPAddress -InterfaceAlias "Ethernet" -IPAddress 192.168.100.2 -DefaultGateway 192.168.100.1 -PrefixLength 24
Set-DnsClientServerAddress -InterfaceAlias "Ethernet" -ServerAddresses ("1.1.1.1")

# Undo this:
# From inside the VM, change network to use DHCP
# Change used switch to `Default Switch`
# Remove the NAT and switch
Get-NetNat | Remove-NetNat
Remove-VMSwitch VmNAT
```
