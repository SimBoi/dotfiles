pragma ComponentBehavior: Bound
import QtQuick

StyledButton {
    id: root
    property bool centered
    property alias leadingText: leadingText
    property alias trailingText: trailingText

    StyledText {
        id: leadingText
        anchors.fill: parent
        anchors.leftMargin: 11
        anchors.rightMargin: 11
        verticalAlignment: Text.AlignVCenter
        horizontalAlignment: root.centered ? Text.AlignHCenter : Text.AlignLeft
        text: root.leadingText
    }

    StyledText {
        id: trailingText
        anchors.verticalCenter: parent.verticalCenter
        anchors.right: parent.right
        anchors.rightMargin: 11
        text: root.trailingText
    }
}
