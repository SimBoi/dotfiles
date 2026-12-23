pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Services.Mpris
import qs.components.basic

StyledCard {
    id: root
    implicitHeight: 40
    implicitWidth: 250
    property MprisPlayer player: {
        var players = Mpris.players.values;
        var bestPlayer = undefined;
        for (var i = players.length - 1; i >= 0; i--) {
            console.log(players[i].desktopEntry);
            if (players[i].isPlaying) {
                if (players[i].desktopEntry == "spotify")
                    return players[i];
                bestPlayer = players[i];
            }
        }
        return bestPlayer;
    }

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 5
        anchors.rightMargin: 10
        spacing: 10

        Rectangle {
            id: playerIcon
            Layout.preferredHeight: 30
            Layout.preferredWidth: 30
            radius: 100
            color: "white"
        }

        StyledTextButton {
            id: prevButton
            Layout.preferredHeight: 20
            Layout.preferredWidth: 20
            centered: true
            leadingText.font.pixelSize: 20
            leadingText.font.weight: 600
            leadingText.text: "\udb81\udcae"
            onTapped: player.previous()
        }

        StyledSlider {
            id: seekBar
            Layout.preferredHeight: 4
            Layout.fillWidth: true
            to: player.length
            onPressedChanged: {
                if (!pressed)
                    player.position = value
            }

            Binding {
                when: !seekBar.pressed
                delayed: true
                seekBar.value: player.position
            }
        }

        StyledTextButton {
            id: nextButton
            Layout.preferredHeight: 20
            Layout.preferredWidth: 20
            centered: true
            leadingText.font.pixelSize: 20
            leadingText.font.weight: 600
            leadingText.text: "\udb81\udcad"
            onTapped: player.next()
        }
    }
}
