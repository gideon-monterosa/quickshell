import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland

import "root:/components"

PopupWindow {
    anchor.window: bar
    anchor.rect.x: parentWindow.width / 2 - width / 2
    anchor.rect.y: parentWindow.height + 8

    width: 400
    height: 700
    visible: false

    color: "transparent"

    GlassContainer {
        ColumnLayout {
            anchors {
                fill: parent
            }

            SolidContainer {
                Layout.preferredHeight: 40
                Layout.fillWidth: true
                Layout.margins: 16

                Text {
                    text: "Sound Settings"

                    anchors.centerIn: parent

                    color: "#f2f2f2"

                    font.family: "Manrope"
                    font.pixelSize: 24
                    font.weight: 700
                }
            }

            SolidContainer {
                Layout.fillHeight: true
                Layout.fillWidth: true
                Layout.margins: 16
                Layout.topMargin: 0
            }
        }
    }
}
