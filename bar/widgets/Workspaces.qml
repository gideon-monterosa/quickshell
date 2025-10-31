import QtQuick
import QtQuick.Layouts
import Quickshell.Hyprland

Rectangle {
    id: workspaces

    property int focusedId: Hyprland.focusedWorkspace !== null ? Hyprland.focusedWorkspace.id : 0

    height: 32
    width: rowLayout.implicitWidth + 16
    radius: 16

    color: "#161b22"

    RowLayout {
        id: rowLayout
        anchors {
            fill: parent
            leftMargin: 8
            rightMargin: 8
        }

        Repeater {
            model: [1, 2, 3, 4, 5]
            delegate: MouseArea {
                id: workspace

                readonly property int workspaceId: modelData
                readonly property bool isFocused: workspaceId === workspaces.focusedId

                width: 32
                height: 24

                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: Hyprland.dispatch(`workspace ${workspace.workspaceId}`)

                Rectangle {
                    width: parent.width
                    height: parent.height

                    radius: 12
                    color: isFocused ? "#1f6feb" : (workspace.containsMouse ? "#a5d6ff" : "transparent")

                    Behavior on color {
                        ColorAnimation {
                            duration: 250
                            easing.type: Easing.InOutQuad
                        }
                    }

                    Text {
                        id: text
                        anchors.centerIn: parent
                        color: "#f0f6fc"
                        text: workspace.workspaceId
                    }
                }
            }
        }
    }
}
