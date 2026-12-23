---
title: tmux
---

- Kill session: `Ctrl+b :`, type `kill-session`.
- Detach: `Ctrl+b d`.
- Scroll: `Ctrl+b [`
- Show pane numbers: `Ctrl+b q`.

## Usage

### New session

From shell: `tmux new-session`, `tmux new`, `tmux`.

- With a name: `tmux new -s name`.
- Name the first window: `tmux new -s sname -n wname`.
- Create and detach: `tmux new -s name -d`.

From inside tmux: `Ctrl+b` `:`, type `new` or `new -s name`.

### List sessions

From shell: `tmux list-session`, `tmux ls`.

### Attach to a session

From shell: `tmux attach-session -t name`, `tmux attach -t name`, `tmux a -t name`.

- Attach to the last one: `tmux a`.

From inside tmux: `tmux switch-client -t name`, or `Ctrl+b s` and pick from the list.

### New window

From shell: `tmux new-window`, `tmux neww`.

- With a name: `tmux neww -n name`.
- Target a specific session: `tmux neww -t sname:`
- Start in directory: `tmux neww -c ~/workspaces`.
- Without switching to it: `tmux neww -d`.
- Rename: `tmux renamew newname`, or `tmux rename-window newname`, or `Ctrl+b ,` and type new name.
- Run a command in a new window which will close
  when that command exits: `tmux neww nano hello.txt`.

From inside tmux: `Ctrl+b` `c`.

### New pane

From inside tmux:

- Create below: `Ctrl+b "`.
- Create right: `Ctrl+b %`.
- Navi between panes: `Ctrl+b arrows`.
- Kill current pane: `Ctrl+b x y`.
- Kill specific pane: `tmux kill-pane -t <pane-id>`.

## Tasks

### create 4-pane window

```sh
#!/bin/bash
SESSION_NAME="test"

tmux new-session -d -s $SESSION_NAME -n "window-0"
tmux send-keys -t $SESSION_NAME "clear; echo window-0" C-m

tmux new-window -t $SESSION_NAME:1 -n "window-1"
tmux send-keys -t $SESSION_NAME:1 "clear; echo pane-0" C-m

tmux split-window -h -t $SESSION_NAME:1
tmux send-keys -t $SESSION_NAME:1 "clear; echo pane-2" C-m

tmux split-window -v -t $SESSION_NAME:1.0
tmux send-keys -t $SESSION_NAME:1 "clear; echo pane-1" C-m

tmux split-window -v -t $SESSION_NAME:1.2
tmux send-keys -t $SESSION_NAME:1 "clear; echo pane-3" C-m

tmux attach-session -t $SESSION_NAME
```
