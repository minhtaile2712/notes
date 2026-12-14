---
title: vietnamese
---

# Vietnamese

Keywords: linux vietnamese keyboard, linux vietnamese input method.

- `ibus-m17n` is bad.
- `ibus-unikey` requires less disk than `fcitx5-unikey`.
- `ibus-unikey` `EN` looses 1st key stroke when alt tab to VSCode.
- Enable virtual keyboard: `echo "KWIN_IM_SHOW_ALWAYS=1" | sudo tee -a /etc/environment`.
- https://docs.fedoraproject.org/en-US/fedora/latest/release-notes/desktop/#_ibus_1_5_34

## KDE

- `fcitx5-unikey` is the best. Install: `sudo dnf install fcitx5-unikey`.
- Open `System Settings`, go to `Keyboard`/`Virtual Keyboard`, choose `Fcitx 5`.

## Gnome

- On Gnome, Win+Space has problem, need to be switched to other.
- `Settings` > `Keyboard` > `View and Customize Shortcuts` > `Typing`.
- Click `Switch to next input source`, press Ctrl+Space, click `Set`.
