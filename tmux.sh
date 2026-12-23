#!/usr/bin/env bash

NAME="notes"
BASE="$HOME/workspaces/$NAME"

attach() {
    [ -n "$TMUX" ] && exec tmux switch-client -t "=$NAME"
    exec tmux attach-session -t "=$NAME"
}

tmux has-session -t "=$NAME" 2>/dev/null && attach
tmux new-session -d -s "$NAME" -c "$BASE" || exit 1

tmux send-keys -t "=$NAME:" "clear; npm run dev" Enter

attach
