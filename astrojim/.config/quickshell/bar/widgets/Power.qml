import QtQuick
import Quickshell
import "../core/"

Item {
    id: root

    implicitWidth: label.implicitWidth
    implicitHeight: label.implicitHeight

    BarText {
        id: label
        anchors.centerIn: parent
        text: ""

        MouseArea {
            anchors.fill: parent
            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor
            onDoubleClicked: Quickshell.execDetached(["systemctl", "poweroff"])
        }
    }
}
