import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts

ColumnLayout {
   spacing: 10

   // workspaces module
   Repeater {
      model: 10

      Pill {
         Layout.alignment: Qt.AlignHCenter
         property var ws: Hyprland.workspaces.values.find(w => w.id == index + 1)
         property bool isActive: Hyprland.focusedWorkspace?.id == (index + 1)
         property var nums: ["1","2", "3", "4", "5", "51", "52", "53", "9", "0"]

         iconFont: RomanFont.regular
         icon:  nums[index]
         lable: nums.length

         color: isActive ? Colors.orange : (ws ? Colors.light_blue : Colors.dark_grey)

         MouseArea {
            anchors.fill: parent
            onClicked: Hyprland.dispatch(`hl.dsp.focus({workspace = ${index+1}})`)
         }
      }
   }
}

