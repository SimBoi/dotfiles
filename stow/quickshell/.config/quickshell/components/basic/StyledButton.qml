pragma ComponentBehavior: Bound
import QtQuick
import qs

Rectangle {
    id: root
    required property string leadingText
    property string trailingText: ""
    property bool centered
    signal clicked()
    color: "grey"
    implicitHeight: 30
    implicitWidth: 300
    radius: 100

    StyledText {
        anchors.fill: parent
        anchors.leftMargin: 11
        anchors.rightMargin: 11
        verticalAlignment: Text.AlignVCenter
        horizontalAlignment: root.centered ? Text.AlignHCenter : Text.AlignLeft
        text: root.leadingText
    }

    StyledText {
        anchors.verticalCenter: parent.verticalCenter
        anchors.right: parent.right
        anchors.rightMargin: 11
        text: root.trailingText
    }

    MouseArea {
        anchors.fill: parent
        onClicked: root.clicked()
    }
}
