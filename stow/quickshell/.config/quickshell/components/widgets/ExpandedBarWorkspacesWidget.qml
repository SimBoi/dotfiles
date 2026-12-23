pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import Quickshell.Widgets
import Quickshell.Hyprland
import qs.components.basic

Item {
    id: root
    implicitWidth: 30
    implicitHeight: 40

    Rectangle {
        anchors.bottom: parent.bottom
        width: parent.width
        height: 4
        radius: 100
        color: "white"
    }

    StyledText {
        anchors.centerIn: parent
        font.pixelSize: 18
        font.weight: 600
        text: Hyprland.focusedWorkspace.id
    }

    WheelHandler {
        property var accumulated: 0
        acceptedDevices: PointerDevice.Mouse | PointerDevice.TouchPad
        onWheel: event => {
            accumulated += event.angleDelta.y;

            if (accumulated >= 120 || accumulated <= -120) {
                var newWorkspace = Hyprland.focusedWorkspace.id + (accumulated < 0 ? 1 : -1);
                Hyprland.dispatch(`hl.dsp.focus({workspace=${newWorkspace}})`);
                accumulated = 0;
            }
        }
    }
}
