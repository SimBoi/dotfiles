pragma ComponentBehavior: Bound
import QtQuick

StyledCard {
    id: root
    signal clicked()

    MouseArea {
        anchors.fill: parent
        onClicked: root.clicked()
    }
}
