pragma ComponentBehavior: Bound
import QtQuick
import Qt5Compat.GraphicalEffects
import QtQuick.Layouts
import Quickshell
import Quickshell.Services.Mpris
import qs.components.basic

StyledButton {
    id: root
    implicitHeight: 40
    implicitWidth: 250
    property MprisPlayer player: null
    onTapped: player.togglePlaying()
    onLongPressed: DesktopEntries.heuristicLookup(player.desktopEntry).execute()

    function updatePlayer() {
        var players = Mpris.players.values;

        var spotifyPlayer = players.find(p => p.desktopEntry == "spotify");
        if (spotifyPlayer?.isPlaying) {
            player = spotifyPlayer;
            return;
        }

        var prevPlayer = players.includes(player) ? player : null;
        if (prevPlayer?.isPlaying)
            return;

        var playingPlayer = players.find(p => p.isPlaying);
        if (playingPlayer) {
            player = playingPlayer;
            return;
        }

        if (prevPlayer)
            return;

        player = spotifyPlayer;
    }

    Connections {
        target: Mpris.players

        function onObjectInsertedPost(object, index) {
            root.updatePlayer();
        }

        function onObjectRemovedPost(object, index) {
            root.updatePlayer();
        }
    }

    Instantiator {
        model: Mpris.players

        delegate: Connections {
            required property var modelData
            target: modelData

            function onIsPlayingChanged() {
                root.updatePlayer();
            }
        }
    }

    Loader {
        active: !root.player
        anchors.centerIn: parent
        sourceComponent: noPlayerDetectedComponent
    }

    Loader {
        active: visible && root.player
        anchors.fill: parent
        sourceComponent: playerComponent
    }

    Component {
        id: noPlayerDetectedComponent

        StyledText {
            anchors.centerIn: parent
            text: "Nothing playing"
        }
    }

    Component {
        id: playerComponent

        Item {
            anchors.fill: parent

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
                    color: "black"

                    Image {
                        height: parent.height
                        width: parent.width
                        sourceSize.width: parent.width
                        sourceSize.height: parent.height
                        source: Quickshell.iconPath(DesktopEntries.heuristicLookup(player.desktopEntry).icon)
                        layer.enabled: true
                        layer.effect: OpacityMask {
                            maskSource: Rectangle {
                                anchors.centerIn: parent
                                width: playerIcon.width
                                height: playerIcon.height
                                radius: 100
                            }
                        }
                    }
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
    }
}
