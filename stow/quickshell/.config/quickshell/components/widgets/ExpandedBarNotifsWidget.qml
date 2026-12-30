pragma ComponentBehavior: Bound
import QtQuick
import qs
import qs.components.basic
import Quickshell.Services.Notifications

StyledTextButton {
    id: root
    implicitWidth: leadingText.implicitWidth + leadingText.anchors.leftMargin + leadingText.anchors.rightMargin
    visible: NotifsServer.trackedCount > 0
    leadingText.text: "\udb80\udc9a " + NotifsServer.trackedCount
    leadingText.font.pixelSize: 18
    leadingText.font.weight: 600
    onTapped: barState.pop("components/widgets/PopoutNotifsWidget.qml")
}
