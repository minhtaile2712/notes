---
title: terminal
---

# Terminal

- vercel/hyper: bad scrolling
- alacritty/alacritty: bad scrolling
- Eugeny/tabby: heavy
- Xterm.js: good

## Konsole

Settings > Toolbars Shown > uncheck Main Toolbar & Session Toolbar
Ctrl+Alt+,: Keyboard Shortcuts
Alt+F3: Show window decoration setting
Ctrl+Shift+M: Toggle menu bar
Ctrl+Shift+F: Search

Ctrl+Shift+N: New window
Ctrl+Shift+T: New tab
Ctrl+Shift+'(' or ')': New pane

Shift+Left/Right: Switch tabs
Ctrl+Shift+Arrows: Switch panes

Scroll Shortcut
One line up / down Ctrl + Shift + ↑ / ↓
One page up / down Shift + Page Up / Page Down
Top / bottom of history Shift + Home / End

## KWrite

- Settings > Configure KWrite... > Appearance > Borders > Minimap > uncheck "Show minimap"
- Settings > Toolbars Shown > uncheck alls
- Ctrl + M

## nano

Go to line 11: `Ctrl+Shift+-` > 11 > `Enter`
Search: `Ctrl+W` or `F6` or `Ctrl+F` (v8+) > search-term > `Enter`.
Next: `Alt+W` or `Alt+F` (v8+). Previous: `Alt+Q` or `Alt+B` (v8+).

## top command, command top

- Press `M` (uppercase): Sort by memory usage
- Press `P` (uppercase): Sort by CPU usage (default)
- Press `k`: Kill a process (it'll prompt for PID, then signal)
- Press`c`: Show full command path/args
- Press `e` (lowercase): cycles per-process memory units (default KiB)
- Press `E` (uppercase): cycles summary-area memory units (default MiB)
- Press `1`: Toggle per-core CPU breakdown
- Press `c`: Show full command path/args
- Press `f`: Choose which columns to display
- Press `space`: Force immediate refresh
- Press `q`: Quit

`%Cpu(s)` fields meaning:

- us (user): Time spent running normal user-space processes (your apps, browsers, etc.) — 10.4%
- sy (system)Time spent running kernel/system-level code (handling syscalls, drivers, etc.) — 10.7%
- ni (nice)Time spent on user processes that had their priority manually lowered ("niced") — 0.0%
- id (idle)Time the core spent doing nothing — 78.8%
- wa (I/O wait)Time spent waiting on disk/network I/O to complete (core is idle but blocked on I/O) — 0.0%
- hi (hardware interrupts)Time spent servicing hardware interrupts (e.g. from network cards, keyboards) — 0.0%
- si (software - interrupts)Time spent servicing software interrupts (deferred kernel work) — 0.0%
- st (steal time)Time "stolen" by a hypervisor if you're in a VM — CPU time given to other VMs instead of you — 0.0%

## vim

```sh
# indent
v/V, j/k/arrows, 2>
:10,20>>

:se et sw=4 ts=4
:se et? sw? ts?

:retab/:ret
:10,25ret

# default of vim-enhanced, .virc, .vimrc
:set expandtab shiftwidth=4 tabstop=8
:set list
:set listchars=tab:→\ ,trail:·,lead:·,multispace:·,eol:↵
"➔➜⇥↵
```
