pragma ComponentBehavior: Bound
import QtQuick
import qs.components.basic
import Quickshell.Services.Pipewire
import Quickshell.Services.UPower
import Quickshell.Networking

StyledCard {
    id: root
    implicitHeight: 40
    implicitWidth: row.width + 20

    Row {
        id: row
        anchors.centerIn: parent
        layoutDirection: Qt.RightToLeft
        spacing: 4

        Item {
            id: audioButton
            height: 22
            width: 22

            PwObjectTracker {
                objects: [Pipewire.defaultAudioSink]
            }

            StyledText {
                anchors.centerIn: parent
                text: {
                    if (Pipewire.defaultAudioSink?.audio?.muted)
                        "\ueee8";
                    else if (Pipewire.defaultAudioSink?.audio?.volume > 0.75)
                        "\uf028";
                    else if (Pipewire.defaultAudioSink?.audio?.volume > 0.50)
                        "\uefcf";
                    else if (Pipewire.defaultAudioSink?.audio?.volume > 0.25)
                        "\uf027";
                    else
                        "\uf026";
                }
                font.pixelSize: 18
                font.weight: 600
            }

            HoverHandler {
                onHoveredChanged: {
                    if (hovered)
                        barState.hoverButton(audioButton, "components/widgets/PopoutAudioWidget.qml");
                    else
                        barState.unhoverButton(audioButton);
                }
            }
        }

        Item {
            id: powerButton
            height: 22
            width: 22

            StyledText {
                anchors.centerIn: parent
                text: {
                    if (PowerProfiles.profile == PowerProfile.PowerSaver)
                        "\udb80\udf2a";
                    else if (PowerProfiles.profile == PowerProfile.Balanced)
                        "\udb81\uddd1";
                    else if (PowerProfiles.profile == PowerProfile.Performance)
                        "\udb81\udcc5";
                    else
                        "\udb80\udc83";
                }
                font.pixelSize: 18
                font.weight: 600
            }

            HoverHandler {
                onHoveredChanged: {
                    if (hovered)
                        barState.hoverButton(powerButton, "components/widgets/PopoutPowerWidget.qml");
                    else
                        barState.unhoverButton(powerButton);
                }
            }
        }

        Item {
            id: networkButton
            height: 22
            width: 22

            StyledText {
                id: networkText
                anchors.centerIn: parent
                font.pixelSize: 18
                font.weight: 600
            }

            Timer {
                interval: 1000
                repeat: true
                triggeredOnStart: true
                running: visible
                onTriggered: {
                    var devices = Networking.devices.values;

                    for (var i = 0; i < devices.length; i++) {
                        if (devices[i].type == DeviceType.Wired) {
                            if (devices[i].state == ConnectionState.Connecting) {
                                networkText.text = "\udb82\ude60";
                                return;
                            }
                            if (devices[i].state == ConnectionState.Connected) {
                                networkText.text = "\udb84\udfc9";
                                return;
                            }
                        } else if (devices[i].type == DeviceType.Wifi) {
                            if (devices[i].state == ConnectionState.Connecting) {
                                networkText.text = "\udb82\udfe1";
                                return;
                            }
                            var networks = devices[i].networks.values;
                            for (var j = 0; j < networks.length; j++) {
                                networkText.text = "\udb80\udc02";
                                return;
                            }
                        }
                    }
                    networkText.text = "\udb83\udc9b";
                }
            }

            HoverHandler {
                onHoveredChanged: {
                    if (hovered)
                        barState.hoverButton(networkButton, "components/widgets/PopoutNetworkWidget.qml");
                    else
                        barState.unhoverButton(networkButton);
                }
            }
        }
    }
}
