pragma ComponentBehavior: Bound
import QtQuick
import qs.components.basic
import Quickshell
import Quickshell.Services.UPower

Column {
    width: 150
    spacing: 8

    Rectangle {
        id: powerProfileSwitch
        property int selected: PowerProfiles.profile
        height: 30
        width: parent.width
        radius: 100
        color: "grey"

        Rectangle {
            height: parent.height
            width: parent.width / 3
            radius: 100
            x: parent.selected * parent.width / 3
            color: "white"
        }

        StyledTextButton {
            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter
            leadingText.text: "\udb80\udf2a"
            centered: true
            height: parent.height
            width: parent.width / 3
            color: "transparent"
            leadingText.font.pixelSize: 18
            leadingText.font.weight: 600
            onClicked: PowerProfiles.profile = PowerProfile.PowerSaver
        }

        StyledTextButton {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.verticalCenter: parent.verticalCenter
            leadingText.text: "\udb81\uddd1"
            centered: true
            height: parent.height
            width: parent.width / 3
            color: "transparent"
            leadingText.font.pixelSize: 18
            leadingText.font.weight: 600
            onClicked: PowerProfiles.profile = PowerProfile.Balanced
        }

        StyledTextButton {
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            leadingText.text: "\udb81\udcc5"
            centered: true
            height: parent.height
            width: parent.width / 3
            color: "transparent"
            leadingText.font.pixelSize: 18
            leadingText.font.weight: 600
            onClicked: PowerProfiles.profile = PowerProfile.Performance
        }
    }

    StyledSeparator {
        width: parent.width
    }

    StyledText {
        text: {
            var percentage = Math.floor(UPower.displayDevice.percentage * 100);
            if (percentage == 100)
                "\udb80\udc79 " + percentage + "%";
            else if (percentage > 90)
                "\udb80\udc82 " + percentage + "%";
            else if (percentage > 80)
                "\udb80\udc81 " + percentage + "%";
            else if (percentage > 70)
                "\udb80\udc80 " + percentage + "%";
            else if (percentage > 60)
                "\udb80\udc7f " + percentage + "%";
            else if (percentage > 50)
                "\udb80\udc7e " + percentage + "%";
            else if (percentage > 40)
                "\udb80\udc7d " + percentage + "%";
            else if (percentage > 30)
                "\udb80\udc7c " + percentage + "%";
            else if (percentage > 20)
                "\udb80\udc7b " + percentage + "%";
            else if (percentage > 10)
                "\udb80\udc7a " + percentage + "%";
            else
                "\udb80\udc8e " + percentage + "%";
        }
    }

    StyledText {
        text: {
            if (UPower.displayDevice.timeToEmpty > 0)
                "\udb86\udde6 " + formatTime(UPower.displayDevice.timeToEmpty);
            else
                "\udb86\udde5 " + formatTime(UPower.displayDevice.timeToFull);
        }

        function formatTime(seconds) {
            const hours = Math.floor(seconds / 3600);
            const minutes = Math.floor((seconds % 3600) / 60);
            const secs = seconds % 60;

            return (hours > 0 ? (hours + "h ") : "") + minutes + "m";
        }
    }
}
