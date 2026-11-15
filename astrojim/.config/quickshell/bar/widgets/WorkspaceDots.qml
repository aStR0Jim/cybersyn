pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Quickshell.Hyprland
import "../core/"

Item {
    id: root
    readonly property int cell: 24
    readonly property int extraSpacing: 2
    readonly property int workspaceCount: 5
    readonly property int focusedId: Hyprland.focusedWorkspace ? Hyprland.focusedWorkspace.id : 1

    implicitWidth: workspaceCount * cell
    implicitHeight: cell

    Rectangle {
        id: pill
        width: root.cell
        height: root.cell
        radius: width / 2
        color: "#cfebff"

        property int offset: -1
        x: (Math.max(1, Math.min(root.workspaceCount, root.focusedId)) - 1) * (root.cell + root.extraSpacing) + offset

        Behavior on x {
            NumberAnimation {
                duration: 220
                easing.type: Easing.OutCubic
            }
        }
    }

    Row {
        spacing: 2
        Repeater {
            model: root.workspaceCount
            delegate: Item {
                id: cellItem
                required property int index

                readonly property int wsId: index + 1
                readonly property bool isActive: root.focusedId === wsId
                readonly property bool hasWindows: root.workspaceHasWindows(wsId)

                width: root.cell
                height: root.cell

                BarText {
                    anchors.centerIn: parent
                    text: cellItem.wsId
                    color: cellItem.isActive ? "#3c464d" : "#cdd6f4"
                    opacity: cellItem.isActive ? 1.0 : (cellItem.hasWindows ? 1.0 : 0.35)

                    Behavior on color {
                        ColorAnimation {
                            duration: 150
                        }
                    }
                    Behavior on opacity {
                        NumberAnimation {
                            duration: 150
                        }
                    }
                }
                MouseArea {
                    anchors.fill: parent
                    onClicked: Hyprland.dispatch("workspace " + cellItem.wsId)
                }
            }
        }
    }
    function workspaceHasWindows(id) {
        const list = Hyprland.workspaces.values;
        for (let i = 0; i < list.length; i++) {
            if (list[i].id === id)
                return list[i].toplevels.values.length > 0;
        }
        return false;
    }
}
