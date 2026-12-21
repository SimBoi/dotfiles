pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import Quickshell.Widgets
import Quickshell.Hyprland

Item {
    id: root

    property real gapSize: 4
    property string highlightedColor: "white"
    property string neutralColor: "gray"
    readonly property real workspaceBarSize: (width - gapSize * 5) / 6
    implicitWidth: Screen.width / 9
    implicitHeight: 20

    Row {
        anchors.centerIn: parent

        WorkspaceIndicator {
            workspaceId: 1
        }
        Gap {}
        WorkspaceIndicator {
            workspaceId: 2
        }
        Gap {}
        WorkspaceIndicator {
            workspaceId: 3
        }
        Gap {}
        WorkspaceIndicator {
            workspaceId: 4
        }
        Gap {}
        WorkspaceIndicator {
            workspaceId: 5
        }
        Gap {}
        WorkspaceIndicator {
            workspaceId: 6
        }
    }

    component WorkspaceIndicator: Rectangle {
        id: workspaceIndicator
        required property int workspaceId

        anchors.verticalCenter: parent.verticalCenter
        radius: 100
        width: root.workspaceBarSize
        height: Hyprland.focusedWorkspace.id == workspaceId ? root.height : (root.height / 2)
        color: Hyprland.focusedWorkspace.id == workspaceId ? root.highlightedColor : root.neutralColor
    }

    component Gap: Item {
        width: root.gapSize
        height: 1
    }
}
