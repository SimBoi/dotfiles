pragma ComponentBehavior: Bound
import QtQuick

StyledCard {
    id: root
    required property int selected
    required property var choices
    property int choiceFontSize: 18
    property int choiceFontWeight: 600
    property alias selectionHighlight: selectionHighlight
    color: "grey"

    StyledCard {
        id: selectionHighlight
        height: root.height
        width: root.width / root.choices.length
        x: root.selected * root.width / root.choices.length
        color: "white"
    }

    Row {
        anchors.verticalCenter: parent.verticalCenter
        Repeater {
            model: root.choices.length

            StyledTextButton {
                required property int modelData
                anchors.verticalCenter: parent.verticalCenter
                centered: true
                leadingText.text: root.choices[modelData]
                height: root.height
                width: root.width / root.choices.length
                color: "transparent"
                leadingText.font.pixelSize: root.choiceFontSize
                leadingText.font.weight: root.choiceFontWeight
                onTapped: root.selected = modelData
            }
        }
    }
}
