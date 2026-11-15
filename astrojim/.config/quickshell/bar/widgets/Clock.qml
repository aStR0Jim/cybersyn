import QtQuick
import Quickshell
import "../core/"

Item {
    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }

    BarText {
        id: clockText
        anchors.centerIn: parent
        text: Qt.formatDateTime(clock.date, "HH:mm - dd/MM")
    }
}
