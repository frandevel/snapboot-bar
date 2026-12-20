import QtQuick
import qs.Commons as Commons
import qs.Ui as Ui

// Adapted from Snapboot's omarchy-plugin/BarWidget.qml (MIT).
Ui.BarWidget {
  id: root
  moduleName: "io.github.frandevel.snapboot-bar"

  // BarIconButton handles both bar orientations and the bar's foreground.
  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  readonly property string menuCommand: [
    'bin=$(type -P snapboot) || bin="$HOME/.local/bin/snapboot"',
    'if [[ -f "$bin" && -x "$bin" ]]; then',
    '  exec "$bin" menu --gui',
    'else',
    '  notify-send "Snapboot Bar" "Snapboot not found. Install it in PATH or ~/.local/bin."',
    'fi'
  ].join("\n")

  Ui.BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: "\u{f056e}"
    slotSize: Commons.Style.bar.statusSlot
    tooltipText: "Open Snapboot menu"

    onPressed: function(mouseButton) {
      if (root.bar && mouseButton === Qt.LeftButton)
        root.bar.run(root.menuCommand)
    }
  }
}
