import Quickshell
import Quickshell.Wayland
import Quickshell.Io
import Quickshell.Hyprland // Hyprland IPC access
import QtQuick
import QtQuick.Layouts

Scope {
   Variants {
      model: Quickshell.screens

      delegate: Component {
         PanelWindow {
            required property var modelData
            screen: modelData

            anchors {
               top: true
               left: true
               bottom: true
            }
            implicitWidth: 100
            color: "#1a1b26"

            // create data collectors

            Poller {
               id: clock
               command: "date +%H:%M"
               interval: 60000

            }

            Poller {
               id: internet
               command: "nmcli -t -f NAME connection show --actice | head -n1"
               interval: 60000
            }

            Poller {
               id: bat
               command: "cat /sys/class/power_supply/BAT0/capacity"
               interval: 60000
            }

            // top
            ColumnLayout {
               id: top_group
               anchors.top: parent.top
               spacing: 12

               // clock module
               Pill {
                  Layout.alignment: Qt.AlignHCenter
                  icon: ""
                  lable: Time.time
               }

               

               Item {Layout.fillHeight: true}

            }

            // middle
            ColumnLayout {
               id: middle_group
               anchors.centerIn: parent

               // workspaces module
               Repeater {
                  model: 9

                  Text {
                     Layout.alignment: Qt.AlignHCenter
                     property var ws: Hyprland.workspaces.values.find(w => w.id == index + 1)
                     property bool isActive: Hyprland.focusedWorkspace?.id == (index + 1)

                     text: index + 1
                     color: isActive ? "#0db9d7" : (ws ? "#7aa2f7" : "#444b6a")
                     font {pixelSize: 14; bold: true}

                     MouseArea {
                        anchors.fill: parent
                        onClicked: Hyprland.dispatch(`hl.dsp.focus({workspace = ${index+1}})`)
                     }
                  }
               }

            }

            ColumnLayout {
               id: bottom_group
               anchors.bottom: parent.bottom

               Pill {
                  Layout.alignment: Qt.AlignHCenter
                  icon: "wifi"
                  lable: internet.value

               }
            }
         }
      }

   }
}



