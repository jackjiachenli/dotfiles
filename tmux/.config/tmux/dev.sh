#!/bin/bash

export PATH="/opt/homebrew/bin:$PATH"

if [ -n "$(tmux list-clients -t =main 2> /dev/null)" ]; then
  exec sesh picker -i
fi

exec tmux new-session -A -s main
