pragma ComponentBehavior: Bound
import QtQuick

Item {
    implicitHeight: 6
    implicitWidth: 300

    Rectangle {
        anchors.verticalCenter: parent.verticalCenter
        color: "grey"
        implicitHeight: 2
        implicitWidth: parent.width
    }
}
