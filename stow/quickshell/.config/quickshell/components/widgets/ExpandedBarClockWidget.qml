pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import qs.components.basic

StyledText {
    text: Qt.formatDateTime(clock.date, "ddd dd | hh:mm")

    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }
}
