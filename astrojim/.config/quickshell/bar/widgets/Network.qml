import QtQuick
import Quickshell
import Quickshell.Networking
import "../core/"

Item {
    id: root

    // Report the inner text's actual size to parent RowLayouts
    implicitWidth: label.implicitWidth
    implicitHeight: label.implicitHeight

    // 1. Find the first connected network device (prioritizing wired if needed)
    property var primaryDevice: {
        const devices = Networking.devices.values;
        for (let i = 0; i < devices.length; i++) {
            const dev = devices[i];
            if (dev && dev.connected) {
                return dev;
            }
        }
        return null;
    }

    // 2. Find the active WifiNetwork if primaryDevice is Wi-Fi
    property var activeNetwork: {
        if (!primaryDevice || primaryDevice.type !== DeviceType.Wifi || !primaryDevice.networks)
            return null;

        const nets = primaryDevice.networks.values;
        for (let i = 0; i < nets.length; i++) {
            if (nets[i].connected)
                return nets[i];
        }
        return null;
    }

    property bool connected: primaryDevice !== null && primaryDevice.connected
    property string ssid: activeNetwork ? activeNetwork.name : ""

    // Note: Quickshell signalStrength is typically normalized 0.0 - 1.0 (multiply by 100 if so)
    property int signalStrength: {
        if (!activeNetwork)
            return -1;
        const raw = activeNetwork.signalStrength;
        return raw <= 1.0 ? Math.round(raw * 100) : Math.round(raw);
    }

    BarText {
        id: label
        anchors.centerIn: parent
        text: {
            if (!root.connected)
                return "󰤮";
            if (root.primaryDevice.type === DeviceType.Wired)
                return "";
            if (root.signalStrength >= 80)
                return "󰤨";
            if (root.signalStrength >= 60)
                return "󰤥";
            if (root.signalStrength >= 40)
                return "󰤢";
            if (root.signalStrength >= 20)
                return "󰤟";
            return "󰤯"; // Always include a fallback string return
        }

        MouseArea {
            anchors.fill: parent
            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor
            onClicked: Quickshell.execDetached(["kitty", "--class", "floating-nmtui", "-e", "nmtui"])
        }
    }
}
