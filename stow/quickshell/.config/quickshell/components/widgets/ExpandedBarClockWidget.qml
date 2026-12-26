pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import qs.components.basic

StyledText {
    text: Qt.formatDateTime(clock.date, "\udb80\udced ddd dd  \uf017 hh:mm")
    verticalAlignment: Text.AlignVCenter
    font.pixelSize: 18
    font.weight: 600

    SystemClock {
        id: clock
        enabled: visible
        precision: SystemClock.Minutes
    }
}
