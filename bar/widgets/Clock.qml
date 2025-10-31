import Quickshell
import QtQuick
import QtQuick.Layouts

Rectangle {
    id: clock

    height: 32
    width: clockText.width + 16
    radius: 16

    color: "#161b22"

    SystemClock {
        id: systemClock
        precision: SystemClock.Minutes
    }

    Text {
        id: clockText
        text: systemClock.date.toLocaleString(Qt.locale(), "hh:mm")

        color: "#f0f6fc"
        anchors.centerIn: parent
    }
}
