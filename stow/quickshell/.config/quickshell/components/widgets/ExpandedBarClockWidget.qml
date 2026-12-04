pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import qs.components.basic

Row {
    StyledText {
        anchors.verticalCenter: parent.verticalCenter
        text: Qt.formatDateTime(clock.date, "hh:mm  \udb80\udced ddd dd")
        font.pixelSize: 18
        font.weight: 600

        SystemClock {
            id: clock
            enabled: visible
            precision: SystemClock.Minutes
        }
    }
}
