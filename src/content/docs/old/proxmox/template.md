---
title: template
---

# PVE Templating

- https://pve.proxmox.com/wiki/Cloud-Init_Support
- https://github.com/UntouchedWagons/Ubuntu-CloudInit-Docs

```sh
wget https://cloud-images.ubuntu.com/releases/noble/release/ubuntu-24.04-server-cloudimg-amd64.img
# qemu-img info ubuntu-24.04-server-cloudimg-amd64.img
qemu-img resize ubuntu-24.04-server-cloudimg-amd64.img 32G
```

Create a template:

```sh
mkdir /var/lib/vz/snippets
cat > /var/lib/vz/snippets/vendor-data.yaml << EOF
#cloud-config
runcmd:
  - apt update
  - apt install -y qemu-guest-agent
  - systemctl enable --now qemu-guest-agent
EOF

qm create 2712 \
--cpu host --net0 virtio,bridge=vmbr0 --ostype l26 --agent 1 \
--serial0 socket --vga serial0 \
--ide0 local-lvm:cloudinit \
--scsihw virtio-scsi-single

IMG_PATH="/root/downloads/ubuntu-24.04-server-cloudimg-amd64.img"
qm set 2712 \
--scsi0 local-lvm:0,discard=on,iothread=on,import-from=$IMG_PATH \
--boot order=scsi0

qm set 2712 \
--cicustom  "vendor=local:snippets/vendor-data.yaml" \
--ciuser user1 \
--cipassword $(openssl passwd -6 ffff) \
--ipconfig0 ip=dhcp

# convert vm into template
qm template 2712

# clone template into a vm
qm clone 2712 100
qm set 100 --cores 2 --memory 2048
```
