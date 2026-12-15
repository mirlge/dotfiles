import QtQuick
import QtQuick.Controls
import qs.services

TextField {
  color: Theme.fg
  selectionColor: Theme.accent
  selectedTextColor: Theme.bg
  focus: true

  font {
    family: "JetBrainsMono Nerd Font Mono"
    pixelSize: 14
  }

  background: Rectangle { radius: 10; color: Theme.bg }
}
