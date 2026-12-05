pragma ComponentBehavior: Bound
import QtQuick

StyledButton {
    id: root
    required property string leadingText
    property string trailingText: ""
    property bool centered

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
}
