pragma ComponentBehavior: Bound
import QtQuick
import qs
import qs.components.basic
import Quickshell
import Quickshell.Services.Notifications

Item {
    id: root
    width: 600
    height: 600

    StyledSelection {
        id: tabSelection
        width: parent.width
        color: "transparent"
        selectionHighlight.width: width / 4
        selectionHighlight.x: selected * width / 2 + width / 4 - selectionHighlight.width / 2
        selected: 0
        choices: ["Recent", "Past"]
    }

    Loader {
        anchors.top: tabSelection.bottom
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.margins: 5
        active: tabSelection.selected == 0
        sourceComponent: recentNotifsComponent
    }

    Loader {
        anchors.top: tabSelection.bottom
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.margins: 5
        active: tabSelection.selected == 1
        sourceComponent: pastNotifsComponent
    }

    Component {
        id: recentNotifsComponent

        Column {
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 8

            Repeater {
                model: NotifsServer.server.trackedNotifications

                NotifCard {}
            }
        }
    }

    Component {
        id: pastNotifsComponent

        Item {
            StyledText {
                anchors.centerIn: parent
                text: "Absolute Noise"
            }
        }
    }

    component NotifCard: StyledButton {
        id: notifCard
        required property Notification modelData
        property bool expanded: false
        width: parent.width
        height: 100
        onTapped: expanded = true

        StyledText {
            id: notifSummary
            anchors.top: parent.top
            text: notifCard.modelData.summary
        }

        StyledText {
            id: notifBody
            anchors.top: notifSummary.top
            text: notifCard.modelData.body
        }
    }
}
