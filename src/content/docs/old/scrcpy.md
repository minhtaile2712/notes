---
title: scrcpy
---

# scrcpy

Keywords: Android mirror, Android screen mirror

## Installation

https://github.com/Genymobile/scrcpy/releases/latest

## Shortcuts

https://github.com/Genymobile/scrcpy/blob/master/doc/shortcuts.md

`Alt+o`: Turn screen off
`Alt+Shift+o`: Turn screen on

`Alt+p`: Power button
`Alt+m`: Unblock screen

`Alt+r`: Rotate
`Alt+w`: Fit window
`Alt+g`: Resize window to 1:1 (pixel-perfect)

`Alt+i`: Toggle FPS counter

## usage

Mirror and control

```sh
# https://github.com/Genymobile/scrcpy/blob/master/doc/connection.md#tcpip-wireless

# Step 1: Connect the phone to the PC via USB
# Run this and allow on the PC/Phone:
scrcpy

# Step 2: Close previous connection.
# Run this to access the phone via WiFi:
scrcpy --tcpip

# From now on, the phone can be access by running:
scrcpy --tcpip=google-pixel-5a
```

Control only

```sh
# https://github.com/Genymobile/scrcpy/blob/master/doc/otg.md

scrcpy --otg -s 19181JECB04219
scrcpy --otg
```

Virtual display

```sh
scrcpy --new-display=1920x1080
scrcpy --new-display=1920x1080/420  # force 420 dpi
scrcpy --new-display         # use the main display size and density
scrcpy --new-display=/240    # use the main display size and 240 dpi
```

## Video Options

```sh
https://github.com/Genymobile/scrcpy/blob/master/doc/video.md

scrcpy --max-size=1200
scrcpy -m1200

scrcpy --video-bit-rate=2M
scrcpy -b2M

scrcpy --max-fps=30
scrcpy --print-fps

scrcpy --video-codec=h265
scrcpy --video-codec=h264

scrcpy --list-encoders
```

Examples

```sh
adb devices

scrcpy --tcpip=google-pixel-5a -m1200 --max-fps=30 -b1 # recommended
scrcpy --tcpip=lenovo-tb321fu -m1280 --max-fps=30 -b1 # recommended

scrcpy --start-app=com.android.chrome --max-fps=30 --new-display=1920x1200/240
scrcpy --start-app=com.zing.zalo --max-fps=30 --new-display=720x1280/240
```

```
343dpi 100/3019*8.8*2.5=0.729
163dpi 100/4406*27*1.25 = 0.766

100/3019*8.8*2.5 = 100/4406*27*x

8.8*2.5/3019*4406/27=1.18916

343 => 2.5
163 => 1.18916

1.18916 = 2.5* 163/343
        = 2.5* (4406/27) / (3019/8.8)


2.5*4406/3019*8.8/27
=
1.18916


160 1
? 1.18916

1.18916*160 = 190 dpi


1024x640 2.5 2560x1600

2560/2.5=1024
x/1.18916=1024
x = 1024*1.18916 = 1217.7
=> 1218x751

190 = 1.1875

1216/1.1875 = 1024
760/1.1875=640

scrcpy --start-app=com.android.chrome --max-fps=30 --new-display=1218x761/190 # calculated, correct size
scrcpy --start-app=com.android.chrome --max-fps=30 --new-display=1216x760/190 # spot on res
```
