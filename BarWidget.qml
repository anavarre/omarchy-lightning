import QtQuick
import qs.Ui

BarWidget {
  id: root
  moduleName: "anavarre.lightning"

  // On a left/right bar the widget spans the bar's width and stacks along it;
  // on a top/bottom bar it spans the bar's height.
  implicitWidth: root.vertical ? root.barSize : button.implicitWidth
  implicitHeight: root.vertical ? button.implicitHeight : root.barSize

  WidgetButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: "󱐋"
    tooltipText: "Lightning launcher"
    onPressed: function(buttonCode) {
      if (root.bar && buttonCode === Qt.LeftButton)
        root.bar.run("omarchy-shell shell toggle anavarre.lightning")
    }
  }
}
