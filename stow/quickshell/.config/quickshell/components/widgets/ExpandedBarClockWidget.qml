pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import qs.components.basic
import qs

Row {
    StyledText {
        anchors.verticalCenter: parent.verticalCenter
        text: "\udb80\udced"
        font.pixelSize: 22
    }
    StyledText {
        anchors.verticalCenter: parent.verticalCenter
        text: Qt.formatDateTime(clock.date, " ddd dd | hh:mm")
        font.pixelSize: 18
        font.weight: 600

        SystemClock {
            id: clock
            enabled: visible
            precision: SystemClock.Minutes
        }
    }
}
