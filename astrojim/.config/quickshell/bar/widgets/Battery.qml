import QtQuick
import Quickshell.Services.UPower
import "../core/"

Item {
    id: root

    // Report the inner text's actual size to parent RowLayouts
    implicitWidth: label.implicitWidth
    implicitHeight: label.implicitHeight

    // Use displayDevice (the aggregated primary battery) instead of UPower.devices[0]
    property var battery: UPower.displayDevice
    property bool hasBattery: battery && battery.isLaptopBattery && battery.ready
    property int charge: hasBattery ? Math.round(battery.percentage * 100) : -1
    property bool charging: hasBattery && (battery.state === UPowerDeviceState.Charging || battery.state === UPowerDeviceState.FullyCharged || battery.state === UPowerDeviceState.PendingCharge)

    BarText {
        id: label
        text: {
            if (!root.battery) {
                return "󱟨";
            }
            if (!root.charging) {
                if (root.charge >= 99)
                    return "󰁹";
                if (root.charge >= 90)
                    return "󰂂";
                if (root.charge >= 80)
                    return "󰂁";
                if (root.charge >= 70)
                    return "󰂀";
                if (root.charge >= 60)
                    return "󰁿";
                if (root.charge >= 50)
                    return "󰁾";
                if (root.charge >= 40)
                    return "󰁽";
                if (root.charge >= 30)
                    return "󰁼";
                if (root.charge >= 20)
                    return "󰁻";
                if (root.charge >= 10)
                    return "󰁺";
                if (root.charge >= 0)
                    return "󱃍";
            }
            if (root.charging) {
                if (root.charge >= 99)
                    return "󰂅";
                if (root.charge >= 90)
                    return "󰂋";
                if (root.charge >= 80)
                    return "󰂊";
                if (root.charge >= 70)
                    return "󰢞";
                if (root.charge >= 60)
                    return "󰂉";
                if (root.charge >= 50)
                    return "󰢝";
                if (root.charge >= 40)
                    return "󰂈";
                if (root.charge >= 30)
                    return "󰂇";
                if (root.charge >= 20)
                    return "󰂆";
                if (root.charge >= 10)
                    return "󰢜";
                if (root.charge >= 0)
                    return "󰢟";
            }
            return "󱟨";
        }

        color: {
            if (!root.charging) {
                if (root.charge < 30 && root.charge > 10)
                    return "#decd31";
                if (root.charge <= 10)
                    return "#de4231";
            }
            if (root.charging) {
                return "#78ff7d";
            }
            return "#cfebff";
        }
    }
}
