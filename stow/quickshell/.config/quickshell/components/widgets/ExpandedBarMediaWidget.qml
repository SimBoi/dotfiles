pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Services.Mpris
import qs.components.basic

StyledButton {
    id: root
    implicitHeight: 40
    implicitWidth: 250
    property MprisPlayer prevPlayer: undefined
    property MprisPlayer player: {
        var players = Mpris.players.values;

        var spotifyPlayer = players.find(p => p.desktopEntry == "spotify");
        if (spotifyPlayer?.isPlaying)
            return spotifyPlayer;

        var prevPlayer = players.includes(root.prevPlayer) ? root.prevPlayer : undefined;
        if (prevPlayer?.isPlaying)
            return prevPlayer;

        var playingPlayer = players.find(p => p.isPlaying);
        if (playingPlayer)
            return playingPlayer;

        if (prevPlayer)
            return prevPlayer;

        return spotifyPlayer;
    }
    onPlayerChanged: prevPlayer = player
    onTapped: player.togglePlaying()

    WheelHandler {
        property var accumulated: 0
        acceptedDevices: PointerDevice.Mouse | PointerDevice.TouchPad
        onWheel: event => {
            accumulated += event.angleDelta.y;

            if (accumulated >= 120 || accumulated <= -120) {
                player.volume += accumulated > 0 ? 0.1 : -0.1;
                accumulated = 0;
            }
        }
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
                    player.position = value;
            }

            Binding on value {
                when: !seekBar.pressed
                delayed: true
                value: player.position
            }

            Timer {
                running: visible && player?.isPlaying === true
                interval: 1000
                repeat: true
                triggeredOnStart: true
                onTriggered: player.positionChanged()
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
