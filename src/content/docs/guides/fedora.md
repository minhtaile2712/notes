---
title: Fedora
---

This guide explains what to do after a fresh installation of Fedora KDE.

## To-dos

```sh
sudo systemctl enable --now sshd
sudo dnf config-manager setopt max_parallel_downloads=10 # /etc/dnf/dnf.conf

flatpak remote-modify --disable fedora # fix Discover hang
sudo fedora-third-party enable
sudo dnf install -y google-chrome-stable

flatpak install -y io.missioncenter.MissionCenter
flatpak install -y com.getpostman.Postman
flatpak install -y io.dbeaver.DBeaverCommunity
flatpak install -y io.podman_desktop.PodmanDesktop
flatpak install -y org.qbittorrent.qBittorrent
flatpak install -y org.onlyoffice.desktopeditors
sudo dnf remove -y libreoffice*
```

### Configure software center

1. Open the **Discover** app.
2. In the sidebar, click **Settings**.
3. Next to **Flatpak**, click **Make Default**.
4. In the top-right corner, click the three-dot button, \
   then click **Configure Updates...**.
5. In the window that opens, select **Immediately**, then click **Apply**.

### Change taskbar behavior

1. Right-click the taskbar, select **Configure Icons-Only Task Manager...**.
2. In the window that opens, in the sidebar, click **Behavior**.
3. For **Clicking grouped task**, select **Shows small window previews**, \
   then click **OK**.

### Change drag-drop behavior

1. Open the **System Settings** app.
2. In the sidebar, under the **Workspace** group, select **General Behavior**.
3. Scroll down to the **Drag and Drop** section.
4. For **When dragging files or folders**, choose **Move if on the same device**, \
   then click **Apply**.

### Change Alt+Tab behavior

1. Open the **System Settings** app.
2. In the sidebar, under **Apps & Windows** , select **Window Management**.
3. In the sidebar, select **Task Switcher**, uncheck **Show selected window**, \
   then click **Apply**.
4. In the top-left corner, click **< Back**.
5. In the sidebar, under **Appearance & Style** , select **Animations**.
6. At **Fading popups** item, uncheck **Fade popups in and out**, click **Apply**.

## Optional

### Add swap

1. Open the **KDE Partition Manager** app.
2. In the left pane, select the correct boot disk.
3. In the right pane, right-click `fedora` partition, then click **Resize/Move**.
4. Edit **Size** so that **Free space after** is at least equal to RAM size, \
   then click **OK**.
5. Right-click the `unallocated` space, then click **New**.
6. For **File system**, choose **Linux swap**, then click **OK**.
7. In the top-left corner, click **Apply**.
8. Reboot for the changes to take effect.

### Enable Hibernate

After [adding swap](#add-swap), run:

```sh
PART=$(swapon --show=NAME --noheadings | grep -v zram)
UUID=$(lsblk -no UUID $PART)
sudo grubby --update-kernel=ALL --args="resume=UUID=$UUID"
sudo dracut -f --regenerate-all
```

This works right away. Try it now:

```sh
systemctl hibernate
```
