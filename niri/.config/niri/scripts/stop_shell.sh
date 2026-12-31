#!/usr/bin/env bash
stop_polkitagent() {
  killall polkit-kde-authentication-agent-1
}
stop_gcr() {
  killall gcr-ssh-agent
}
stop_idle() {
  killall swayidle
}
stop_waypaper() {
  killall hyprpaper swaybg
}
stop_clipman() {
  killall wl-paste
}
stop_quickshell() {
  [ "$1" = '-f' ] && qs -c mirge kill
}
stop_osd() {
  killall swayosd-server
}
stop_batsignal() {
  killall batsignal
}
stop_launcher() {
  killall elephant
  killall walker
}

stop_all() {
  stop_polkitagent
  stop_gcr
  stop_idle
  [ -z "$KEEP_WAYPAPER" ] && stop_waypaper
  stop_clipman
  stop_quickshell "$2"
  stop_osd
  stop_batsignal
  stop_launcher
}

eval "stop_${1:-all}"
