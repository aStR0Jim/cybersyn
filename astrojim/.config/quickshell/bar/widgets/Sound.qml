import QtQuick
import Quickshell.Services.Pipewire
import "../core/"

Item {
    id: root

    // Report the inner text's actual size to parent RowLayouts
    implicitWidth: label.implicitWidth
    implicitHeight: label.implicitHeight

    PwObjectTracker {
        objects: [Pipewire.defaultAudioSink]
    }

    property var sink: Pipewire.defaultAudioSink?.audio ?? null
    property real volume: sink ? sink.volume : 0
    property bool muted: sink ? sink.muted : false

    BarText {
        id: label
        text: {
            if (root.muted)
                return "󰸈";
            if (root.volume >= 0.66)
                return "";
            if (root.volume >= 0.33)
                return "";
            if (root.volume >= 0.01)
                return "";
            return "";
        }
    }
}
