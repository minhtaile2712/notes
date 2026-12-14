---
title: tmux
---

## Usage

- Kill whole session: `cb + :`, type `kill-session`, hit `Enter`.
- Deattach: `Ctrl+b` `d`.
- Scroll: `C-b [`
- Show pane numbers: `cb + q`.

### New session

From shell: `tmux new` (or `tmux new-session`, `tmux`).

- With a name: `tmux new -s name`.
- Also name the first window: `tmux new -s sname -n wname`.
- Create it in background: `tmux new -s name -d`.

From inside tmux: `Ctrl+b` `:`, type `new` or `new -s name`.

### List sessions

`tmux ls` (or `tmux list-sessions`).

### Attach to a session

From shell: `tmux a -t name` (or `tmux attach-session -t name`, `tmux attach -t name`).

- Most recent: `tmux a`.

From inside tmux: `tmux switch-client -t name` or `Ctrl+b` `s`, pick from a list.

### New window

From shell: `tmux neww` (or `tmux new-window`).

- With name: `tmux neww -n name`.
- In a specific session: `tmux neww -n wname -t sname:`
- Start in directory: `-c ~/workspaces`.
- Without switching to it: `-d`.
- Rename: `Ctrl+b` `,`, or `tmux renamew newname` (or `tmux rename-window newname`).
- A command at the end runs in the new window,
  which closes when the command exits: `tmux new 'top'`.

From inside tmux: `Ctrl+b` `c`.

### New pane

From inside tmux: to below: `Ctrl+b` `"`, to right: `Ctrl+b` `"`.

- Navi between panes: `Ctrl+b` `arrows`.
- Kill current pane: `Ctrl+b` `x`, type `y`.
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

tmux select-window -t $SESSION_NAME:1
tmux attach-session -t $SESSION_NAME
```
