import QtQuick
import QtQuick.Layouts
import Quickshell
import "../core/"

Item {
    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }

    BarText {
        enabled: false
        anchors.centerIn: parent
        // text: Qt.formatDateTime(clock.date, "HH:mm - dd/MM")
    }

    RowLayout {
        anchors.centerIn: parent
        spacing: 0

        BarText {
            // anchors.verticalCenter: parent.verticalCenter
            text: Qt.formatDateTime(clock.date, "HH:mm")
        }

        BarText {
            // anchors.verticalCenter: parent.verticalCenter
            text: "  "
            font.pixelSize: 11
        }

        BarText {
            // anchors.verticalCenter: parent.verticalCenter
            Layout.leftMargin: 3
            text: Qt.formatDateTime(clock.date, "dd/MM")
        }
    }
}
