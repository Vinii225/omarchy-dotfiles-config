import QtQuick
import qs.Commons
import qs.Ui

BarWidget {
  id: root
  moduleName: "ares.shutdown"
  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  Translations { id: strings; directory: Qt.resolvedUrl("i18n") }

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: "󰐥"
    tooltipText: strings.t("tooltip")
    onPressed: function(mouseButton) { root.bar.run("omarchy-menu toggle system") }
  }
}
