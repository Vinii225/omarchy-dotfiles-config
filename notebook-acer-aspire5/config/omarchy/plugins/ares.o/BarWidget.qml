import QtQuick
import QtQuick.Shapes
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// The Omarchy menu button as the helmet of Ares. Left click opens the menu, right click a terminal.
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

  // The helmet from ares-fetch without its fine lines, which blur at this size.
  // Drawn on a 200x200 grid.
  Shape {
    id: helmet
    readonly property real size: 21
    anchors.centerIn: parent
    width: size
    height: size
    preferredRendererType: Shape.CurveRenderer

    ShapePath {
      scale: Qt.size(helmet.size / 200, helmet.size / 200)
      strokeWidth: -1
      fillColor: Commons.Color.accent
      PathSvg { path: "M100 3C58 3 33 32 33 72L49 79C52 54 72 40 100 40C128 40 148 54 151 79L167 72C167 32 142 3 100 3Z" }
    }

    ShapePath {
      scale: Qt.size(helmet.size / 200, helmet.size / 200)
      strokeWidth: -1
      fillColor: Commons.Color.accent
      fillRule: ShapePath.OddEvenFill
      PathSvg { path: "M100 53C70 53 53 72 51 98L48 142C48 163 62 184 89 197H111C138 184 152 163 152 142L149 98C147 72 130 53 100 53Z M61 98C72 94 84 98 92 107V139L100 150 108 139V107C116 98 128 94 139 98C137 114 128 123 115 125L116 152 111 197H89L84 152 85 125C72 123 63 114 61 98Z" }
    }
  }
}
