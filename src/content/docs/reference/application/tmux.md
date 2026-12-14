---
title: tmux
---

# tmux

## Tips

- Deattach: `cb + d`.
- Scroll: `C-b [`
- New window: `C-b c`
- New pane: `C-b "` (to below), `C-b %` (to right),
- Navi between panes: `C-b arrows`

- Kill current pane: `cb + x`, hit `y`.
- Kill specific pane: `tmux kill-pane -t <pane-id>`.
- Kill whole session: `cb + :`, type `kill-session`, hit `Enter`.

- Show pane numbers: `cb + q`.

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
