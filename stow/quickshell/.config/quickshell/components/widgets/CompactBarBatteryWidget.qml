pragma ComponentBehavior: Bound
import qs.components.basic
import QtQuick
import Quickshell.Services.UPower

Item {
    id: root
    property int gap: 4
    implicitWidth: Screen.width / 9
    implicitHeight: 10

    Rectangle {
        id: filledBar
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        height: parent.height
        width: UPower.displayDevice.percentage * parent.width - gap / 2
        radius: 100
        color: "white"
    }

    Rectangle {
        id: emptyBar
        anchors.left: filledBar.right
        anchors.verticalCenter: parent.verticalCenter
        anchors.leftMargin: gap
        height: parent.height
        width: (1 - UPower.displayDevice.percentage) * parent.width - gap / 2
        radius: 100
        color: "grey"
    }
}
