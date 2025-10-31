import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland

import "./widgets"

import "root:/soundPannel"

// helpfull config reference
// https://github.com/AhmedSaadi0/NibrasShell/tree/quickshell/config/quickshell/bars

PanelWindow {
    id: bar
    property var modelData
    screen: modelData

    anchors {
        top: true
        right: true
        left: true
    }

    margins {
        top: 4
        left: 8
        right: 8
    }

    implicitHeight: 32

    color: "transparent"

    Workspaces {
        id: workspaces
        anchors.left: parent.left
    }

    Clock {
        anchors.horizontalCenter: parent.horizontalCenter
    }

    SoundPannel {}
    // Use the wlroots specific layer property to ensure it displays over
    // fullscreen windows.
    // WlrLayershell.layer: WlrLayer.Overlay
}
