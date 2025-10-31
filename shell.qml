import Quickshell
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

import "root:/bar"

ShellRoot {
    Variants {
        // Create the panel once on each monitor.
        model: Quickshell.screens
        Bar {
            screen: modelData
        }
    }
}
