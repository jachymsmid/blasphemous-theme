pragma Singleton

import Quickshell
import QtQuick

Singleton {
   FontLoader {
      id: regular_font
      source: Quickshell.shellPath("../font/Lombardoc-GlLA.ttf")

      onStatusChanged: {
         if (status === FontLoader.Error)
            console.error("Failed to load font")
      }
   }

   readonly property string regular: regular_font.name
   readonly property int small: 12
   readonly property int medium: 16
   readonly property int large: 20
   readonly property int title: 24
}
