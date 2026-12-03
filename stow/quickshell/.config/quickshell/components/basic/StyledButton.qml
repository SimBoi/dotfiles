pragma ComponentBehavior: Bound
import QtQuick

Rectangle {
    id: root
    required property string text
    signal clicked()
    color: "grey"

    StyledText {
        anchors.centerIn: parent
        text: root.text
    }

    MouseArea {
        anchors.fill: parent
        onClicked: root.clicked()
    }
}
