import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Widgets
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import qs.services
import qs.components

PanelWindow {
  id: launcher
  visible: false
  implicitWidth: 500
  implicitHeight: 420
  color: "transparent"

  exclusionMode: ExclusionMode.Ignore
  WlrLayershell.layer: WlrLayer.Overlay
  WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive

  onVisibleChanged: {
    if (visible) {
      search.text = ""
      list.currentIndex = 0
      search.forceActiveFocus()
    }
  }

  property var apps: DesktopEntries.applications.values
    .filter(app => app.name.toLowerCase().includes(search.text.toLowerCase()))
    .sort((a, b) => a.name.localeCompare(b.name))

  function launch(app) {
    app.execute()
    launcher.visible = false
  }

  Rectangle {
    anchors.fill: parent
    radius: 16
    color: Theme.surface
    border.color: Theme.dim

    InputField {
      id: search
      anchors {
        top: parent.top
        left: parent.left
        right: parent.right
        margins: 12
      }
      placeholderText: "Search..."
      onTextChanged: list.currentIndex = 0
      Keys.onDownPressed: list.incrementCurrentIndex()
      Keys.onUpPressed: list.decrementCurrentIndex()
      Keys.onEscapePressed: launcher.visible = false
      onAccepted: if (launcher.apps.length > 0) launcher.launch(launcher.apps[list.currentIndex])
    }

    ListView {
      id: list
      anchors {
        top: search.bottom
        left: parent.left
        right: parent.right
        bottom: parent.bottom
        margins: 12
      }
      clip: true
      model: launcher.apps

      delegate: Rectangle {
        id: rect
        width: ListView.view.width
        height: 44
        radius: 10
        color: ListView.isCurrentItem ? Theme.dim : "transparent"

        required property var modelData
        required property int index

        RowLayout {
          anchors {
            left: parent.left
            leftMargin: 10
            verticalCenter: parent.verticalCenter
          }
          spacing: 12

          IconImage {
            implicitSize: 28
            source: Quickshell.iconPath(rect.modelData.icon, "application-x-executable")
          }

          StyledText {
            Layout.alignment: Qt.AlignVCenter
            text: rect.modelData.name
          }
        }

        MouseArea {
          anchors.fill: parent
          hoverEnabled: true
          onEntered: list.currentIndex = index
          onDoubleClicked: launcher.launch(rect.modelData)
        }
      }
    }
  }

  IpcHandler {
    target: "launcher"
    function toggle(): void { launcher.visible = !launcher.visible }
    function show(): void { launcher.visible = true }
    function hide(): void { launcher.visible = false }
  }
}
