#!/usr/bin/env bash
dbus-update-activation-environment --all
"$(dirname "$0")/start_shell.sh"
udiskie -t --appindicator &
dex -a
