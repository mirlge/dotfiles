#!/usr/bin/env bash
start_polkitagent() {
  /usr/lib/polkit-kde-authentication-agent-1 &
}
start_gcr() {
  mkdir -v "$XDG_RUNTIME_DIR/gcr"
  /usr/lib/gcr-ssh-agent --base-dir "$XDG_RUNTIME_DIR/gcr" &
}
start_idle() {
  swayidle -w &
}
start_waypaper() {
  waypaper --restore --no-post-command &
}
start_clipman() {
  wl-paste -t text --watch "$(dirname "$0")/clipman-keepassxc.sh" &
}
start_quickshell() {
  qs -nc mirge &
}
start_osd() {
  swayosd-server &
}
start_batsignal() {
  batsignal &
}
start_launcher() {
  elephant &
  walker --gapplication-service &
}

start_all() {
  start_polkitagent
  start_gcr
  start_idle
  [ -z "$KEEP_WAYPAPER" ] && start_waypaper
  start_clipman
  start_quickshell
  start_osd
  start_batsignal
  start_launcher
}

eval "start_${1:-all}"
