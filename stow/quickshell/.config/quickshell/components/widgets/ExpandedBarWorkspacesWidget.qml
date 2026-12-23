pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import Quickshell.Widgets
import Quickshell.Hyprland
import qs.components.basic

Rectangle {
    id: root

    implicitWidth: 40
    implicitHeight: 40
    radius: 12
    color: "grey"

    StyledText {
        anchors.centerIn: parent
        font.pixelSize: 18
        font.weight: 600
        text: Hyprland.focusedWorkspace.id
    }

    WheelHandler {
        acceptedDevices: PointerDevice.Mouse | PointerDevice.TouchPad
        onWheel: event => {
            var newWorkspace = Hyprland.focusedWorkspace.id + (event.angleDelta.y < 0 ? 1 : -1);
            Hyprland.dispatch(`hl.dsp.focus({workspace=${newWorkspace}})`);
        }
    }
}
