import QtQuick
import Quickshell
import "wallpaper"
import "bar"

ShellRoot {
    id: root

    // Background wallpaper window (WlrLayer.Background)
    Wallpaper {}

    // Top status bar window (WlrLayer.Top)
    Bar {}
}
