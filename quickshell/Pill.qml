import QtQuick
import QtQuick.Layouts
import qs

Rectangle {
   id: root

   property string icon : ""
   property string lable : ""
   property color iconColor : "#ffffff"
   property color textColor : "#ffffff"
   property color bgColor : "#000000"
   property string textFont : ThemeFont.regular 
   property string iconFont : ThemeFont.regular 
   property int maxLableWidth : 200
   property int fontSize : 16



   implicitWidth: row.implicitWidth + 20
   implicitHeight: 30
   radius: height/2
   color: bgColor

   RowLayout {
      id: row
      anchors.centerIn: parent
      spacing: 8

      Text {
         text: root.icon
         color: root.iconColor
         font.family: root.iconFont
         font.pixelSize: root.fontSize
      }

      Text {
         text: root.lable
         color: root.textColor
         font.family: root.textFont
         font.pixelSize: root.fontSize
         elide: Text.ElideRight
         Layout.maximumWidth: root.maxLableWidth
         visible: root.lable !== ""
      }

   }
}
