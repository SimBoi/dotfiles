pragma ComponentBehavior: Bound
import QtQuick

Rectangle {
    id: root
    required property bool switchedOn
    signal tapped
    implicitHeight: 20
    implicitWidth: 40
    radius: 100
    color: "grey"

    Rectangle {
        height: parent.height
        width: parent.width / 2
        radius: 100
        x: parent.switchedOn ? parent.width / 2 : 0
        color: "white"
    }

    TapHandler {
        onTapped: root.tapped()
    }
}
