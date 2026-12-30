pragma ComponentBehavior: Bound
import QtQuick
import qs.components.basic
import Quickshell
import Quickshell.Services.UPower

Column {
    width: 150
    spacing: 8

    StyledSelection {
        id: powerModeSelection
        height: 30
        width: parent.width
        selected: PowerProfiles.profile
        choices: ["\udb80\udf2a", "\udb81\uddd1", "\udb81\udcc5"]
        onSelectedChanged: {
            if (selected == 0)
                PowerProfiles.profile = PowerProfile.PowerSaver
            if (selected == 1)
                PowerProfiles.profile = PowerProfile.Balanced
            if (selected == 2)
                PowerProfiles.profile = PowerProfile.Performance
        }
    }

    StyledSeparator {
        width: parent.width
    }

    StyledText {
        text: {
            var percentage = Math.floor(UPower.displayDevice.percentage * 100);
            if (percentage > 95)
                "\udb80\udc79 " + percentage + "%";
            else if (percentage > 85)
                "\udb80\udc82 " + percentage + "%";
            else if (percentage > 75)
                "\udb80\udc81 " + percentage + "%";
            else if (percentage > 65)
                "\udb80\udc80 " + percentage + "%";
            else if (percentage > 55)
                "\udb80\udc7f " + percentage + "%";
            else if (percentage > 45)
                "\udb80\udc7e " + percentage + "%";
            else if (percentage > 35)
                "\udb80\udc7d " + percentage + "%";
            else if (percentage > 25)
                "\udb80\udc7c " + percentage + "%";
            else if (percentage > 15)
                "\udb80\udc7b " + percentage + "%";
            else if (percentage > 5)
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
