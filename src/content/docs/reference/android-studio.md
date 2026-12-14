---
title: Android Studio
---

## Installation

Download [here](https://developer.android.com/studio/install).

Extract the `.tar.gz` file and:

```sh
sudo mv android-studio /opt
sudo ln -s /opt/android-studio/bin/studio /usr/local/bin/studio
studio
```

Complete the Android Studio Setup Wizard.

If failed or interrupted, run `rm -rf ~/Android/Sdk/.downloadIntermediates`.

Select `Tools` > `Create Desktop Entry` to create shortcut.
