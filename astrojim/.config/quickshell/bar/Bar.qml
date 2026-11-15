import Quickshell
import Quickshell.Wayland
import QtQuick
import QtQuick.Layouts
import "core"
import "widgets"

PanelWindow {
    id: window

    property bool panelVisible: true
    property bool mouseNearEdge: false

    implicitHeight: 48
    anchors {
        top: true
        left: true
        right: true
    }

    margins {
        top: 0
        left: 0
        right: 0
    }
    exclusiveZone: panelVisible ? implicitHeight - 8 : 0
    exclusionMode: panelVisible ? ExclusionMode.Normal : ExclusionMode.Ignore

    color: "transparent"

    // Edge detection area (invisible wider panel area)
    MouseArea {
        enabled: false
        anchors {
            top: parent.top
            right: parent.right
            left: parent.left
        }
        height: panelVisible ? window.implicitHeight : 4
        hoverEnabled: true

        onEntered: {
            window.panelVisible = true;
            hideTimer.stop();
        }
        onExited: {
            hideTimer.restart();
        }
    }

    Timer {
        id: hideTimer
        interval: 2000
        onTriggered: window.panelVisible = false
    }

    BackgroundEffect.blurRegion: barBlurRegion

    Region {
        id: barBlurRegion
        x: panel.x
        y: panel.y
        width: panel.width
        height: window.panelVisible ? panel.height : Math.max(0, panel.y + panel.height - 5)
    }

    Rectangle {
        id: panel
        height: 32
        anchors {
            left: parent.left
            right: parent.right
            leftMargin: 8
            rightMargin: 8
        }
        y: window.panelVisible ? 8 : -height - 10
        color: "#80191919"
        radius: 17

        border {
            width: 1
            color: "#a5bccc"
        }

        // Smooth slide animation
        Behavior on y {
            NumberAnimation {
                duration: 250
                easing.type: Easing.OutCubic
            }
        }

        WorkspaceDots {
            anchors {
                left: parent.left
                leftMargin: 06
                verticalCenter: parent.verticalCenter
            }
        }

        BarText {
            visible: false
            anchors.centerIn: parent
            text: Qt.formatDateTime(new Date(), "HH:mm - dd/MM")
        }

        Clock {
            anchors.centerIn: parent
        }

        RowLayout {
            anchors {
                right: parent.right
                verticalCenter: parent.verticalCenter
                rightMargin: 12
            }
            spacing: 12

            KeyboardLayout {}

            Network {}

            BarText {
                text: "󰂯"
            }

            Sound {}

            Battery {}

            BarText {
                text: ""
            }
        }
    }
}
