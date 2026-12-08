pragma ComponentBehavior: Bound
import QtQuick
import qs.components.basic
import Quickshell.Services.SystemTray
import qs

StyledCard {
    id: root
    implicitHeight: 40
    implicitWidth: row.width + 20

    Row {
        id: row
        anchors.centerIn: parent
        layoutDirection: Qt.RightToLeft
        spacing: 4

        Repeater {
            model: SystemTray.items

            Image {
                id: button
                required property SystemTrayItem modelData
                height: 22
                width: 22
                sourceSize.width: width
                sourceSize.height: height
                source: modelData.icon

                HoverHandler {
                    enabled: modelData.hasMenu
                    onHoveredChanged: {
                        if (hovered)
                            barState.hoverButton(button, "components/widgets/PopoutTrayMenuWidget.qml", {
                                qsMenuHandle: button.modelData.menu
                            });
                        else
                            barState.unhoverButton(button);
                    }
                }
            }
        }
    }
}
