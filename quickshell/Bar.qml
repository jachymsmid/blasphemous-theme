import Quickshell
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
                color: "transparent"//Colors.grey2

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

                Poller {
                    id: cpu
                    command: "head -1 /proc/stat"
                    interval: 1000
                }

                Image {
                    id: botCornerImg
                    anchors.top: parent.top
                    anchors.left: parent.left
                    source: "assets/CornerDecor.svg"
                    sourceSize.width: parent.width
                    mirrorVertically: true
                    z: 1
                }

                Image {
                    id: topCornerImg
                    anchors.bottom: parent.bottom
                    anchors.left: parent.left
                    source: "assets/CornerDecor.svg"
                    sourceSize.width: parent.width
                    z: 1
                }

                // top
                ColumnLayout {
                    id: top_group
                    anchors.top: parent.top
                    anchors.topMargin: topCornerImg.height / 2
                    z: 2
                    spacing: 12

                    // clock module
                    Pill {
                        icon: ""
                        textColor: Colors.gold
                        bgColor: Colors.black
                        lable: Time.time
                    }

                    Pill {
                        Layout.alignment: Qt.AlignHCenter
                        icon: "CPU"
                        textColor: Colors.orange_saturated
                        bgColor: Colors.black
                        lable: cpu.value
                    }

                    Item {
                        Layout.fillHeight: true
                    }
                }

                // middle
                ColumnLayout {
                    id: middle_group
                    anchors.centerIn: parent

                    WorkspacesModule {}
                }

                ColumnLayout {
                    id: bottom_group
                    anchors.bottom: parent.bottom
                    anchors.bottomMargin: botCornerImg.height / 2

                    // this is going to be the main menu button
                    Pill {
                        Layout.alignment: Qt.AlignHCenter
                        icon: "wifi"
                        lable: internet.value
                        textColor: Colors.white
                        bgColor: Colors.black
                    }
                }
            }
        }
    }
}
