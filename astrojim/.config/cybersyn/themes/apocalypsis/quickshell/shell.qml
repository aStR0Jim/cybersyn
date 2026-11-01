import Quickshell
import QtQuick
import Quickshell.Wayland
import QtQuick.Effects 

PanelWindow {
    // Basic Window Setup
    anchors {
    top: true
    bottom: true
    left: true
    right: true
    }
    color: "transparent"

    WlrLayershell.layer: WlrLayer.Background
    exclusionMode: ExclusionMode.Ignore
    // --- LAYER 1: The Background ---
    Image {
        id: background
        z: 0 
        anchors.fill: parent
        fillMode: Image.PreserveAspectCrop
        source: "/home/astrojim/.config/cybersyn/themes/apocalypsis/background.png"

        visible: false
    }

    MultiEffect {
        source: background
        anchors.fill: background
        z: 0

        saturation: 0.8
        brightness: 0.0
        contrast: 0
    }

    // --- LAYER 2: The Clock ---

    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }

    Text {
        id: clockText
        z: 1
        
        x: 550
        y: 133
        
        renderType: Text.CurveRendering
        opacity: 0

        layer.enabled: true
        layer.smooth: true

        font.pixelSize: 190 
        font.family: "Roboto"
        font.bold: true
        color: "#FFFFFF"
        text: Qt.formatDateTime(clock.date, "hh:mm")
    }


    MultiEffect {
        source: clockText
        anchors.fill: clockText
        z: 1

        shadowEnabled: true
        shadowColor: "black"
        shadowBlur: 1
        shadowHorizontalOffset: -3
        shadowVerticalOffset: 3

        shadowOpacity: 0.1
    }

    // --- LAYER 3: The Overlay (Depth Effect) ---
    Image {
        id: foreground
        z: 2
        anchors.fill: parent
        fillMode: Image.PreserveAspectCrop
        
        source: "/home/astrojim/.config/cybersyn/themes/apocalypsis/foreground.png"
        visible: false
    }

    
    MultiEffect {
        source: foreground
        anchors.fill: foreground
        z: 2

        saturation: 0.8
        brightness: 0.0
        contrast: 0
    }
}
