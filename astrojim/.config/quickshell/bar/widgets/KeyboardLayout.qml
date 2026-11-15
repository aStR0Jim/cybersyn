import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Hyprland
import "../core/"

Item {
    id: root

    implicitWidth: label.implicitWidth
    implicitHeight: label.implicitHeight

    property string currentLayout: "..."

    // Process that runs your existing `kblayout` command and captures stdout
    Process {
        id: layoutProcess
        command: ["kblayout"]
        running: true // Runs immediately on startup to get the initial layout

        stdout: SplitParser {
            onRead: data => {
                const trimmed = data.trim();
                if (trimmed.length > 0)
                    root.currentLayout = trimmed;
            }
        }
    }

    // Listen to Hyprland's IPC socket for layout change events
    Connections {
        target: Hyprland

        function onRawEvent(event) {
            if (event.name === "activelayout") {
                layoutProcess.running = true;
            }
        }
    }

    BarText {
        id: label
        text: root.currentLayout
    }
}
