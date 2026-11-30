pragma ComponentBehavior: Bound
import QtQuick
import qs.components.basic
import Quickshell.Services.SystemTray

Rectangle {
    id: root
    implicitHeight: 30
    implicitWidth: row.width + 20
    radius: 100
    color: "grey"

    Row {
        id: row
        anchors.centerIn: parent

        Repeater {
            model: SystemTray.items

            Image {
                id: button
                required property SystemTrayItem modelData
                height: 24
                width: 24
                source: modelData.icon
                HoverHandler {
                    onHoveredChanged: {
                        if (hovered)
                            barState.hoverButton("components/widgets/PopoutPowerWidget.qml", button);
                        else
                            barState.unhoverButton("components/widgets/PopoutPowerWidget.qml", button);
                    }
                }
            }
        }
    }
}
