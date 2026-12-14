---
title: swap
---

# swap

## Add swap

```sh
SWAP=/swap.img # /swapfile

# sudo swapoff $SWAP && sudo rm $SWAP # if expanding

# sudo dd if=/dev/zero of=$SWAP bs=1M count=8192 # if on HDD
sudo fallocate -l 8G $SWAP # if on SSD
sudo chmod 600 $SWAP

sudo mkswap $SWAP
sudo swapon $SWAP

# echo "$SWAP none swap sw 0 0" | sudo tee -a /etc/fstab # if adding

# check
free -h
swapon --show
cat /proc/swaps
```

## Adjust swappiness

```sh
sysctl vm.swappiness # Get current value
sudo sysctl -w vm.swappiness=10 # Set temporary

sudo nano /etc/sysctl.conf # Set permanent
### paste this
vm.swappiness = 10
###
sudo sysctl -p
```
