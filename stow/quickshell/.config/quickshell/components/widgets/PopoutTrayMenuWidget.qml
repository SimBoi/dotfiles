pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import qs.components.basic

StackView {
    id: root
    anchors.centerIn: parent
    implicitHeight: currentItem.implicitHeight
    implicitWidth: currentItem.implicitWidth

    Component {
        id: trayMenuComponent
        TrayMenu {}
    }
    component TrayMenu: Column {
        id: trayMenu
        property bool showBackButton: false

        Loader {
            active: showBackButton

            sourceComponent: StyledButton {
                text: "back"
                height: 100
                width: 100
                onClicked: root.pop()
            }
        }
        StyledButton {
            height: 100
            width: 100
            text: "next"
            onClicked: root.push(trayMenuComponent, {
                showBackButton: true,
                num: trayMenu.num + 1
            })
        }
        StyledText {
            text: num
        }
    }

    initialItem: TrayMenu {
        showBackButton: false
    }
}
