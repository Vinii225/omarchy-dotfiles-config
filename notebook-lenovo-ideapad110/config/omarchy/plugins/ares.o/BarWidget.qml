import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// The Omarchy menu button as an O. Left click opens the menu, right click a terminal.
BarWidget {
  id: root
  moduleName: "ares.o"
  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  Translations { id: strings; directory: Qt.resolvedUrl("i18n") }

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: " "
    tooltipText: strings.t("tooltip")
    onPressed: function(mouseButton) {
      root.bar.run(mouseButton === Qt.RightButton ? "xdg-terminal-exec" : "omarchy-menu toggle root")
    }
  }

  Rectangle {
    anchors.centerIn: parent
    width: 15
    height: 15
    radius: width / 2
    color: "transparent"
    border.width: 3.5
    border.color: Commons.Color.accent
    antialiasing: true
  }
}
