import Quickshell
import Quickshell.Wayland
import QtQuick

PanelWindow {
   id: widget

   anchors {
      top: true
      right: true
   }
   margins {
      top: 60
      right: 60
   }

   implicitWidth: 240
   implicitHeight: 180
   color: "#f89ad8"

   exclusionMode: ExclusionMode.Ignore
   WlrLayershell.layer: WlrLayer.Bottom

   Rectangle {
      id: mainWidgetCard
      anchors.fill: parent
      color: "transparent"

      Text {
         text: Time.time
         color: "#ffffff"
      }
   }

}
