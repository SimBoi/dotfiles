pragma ComponentBehavior: Bound
import QtQuick
import qs.components.basic
import Quickshell.Services.Pipewire
import Quickshell.Services.UPower
import Quickshell.Bluetooth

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
            id: btButton
            height: 22
            width: 22

            StyledText {
                anchors.centerIn: parent
                text: {
                    if (!Bluetooth.defaultAdapter.enabled)
                        "\udb80\udcb2";
                    else if (Bluetooth.devices.values.some(device => device.connected))
                        "\udb80\udcb1";
                    else
                        "\udb80\udcaf";
                }
                font.pixelSize: 18
                font.weight: 600
            }

            HoverHandler {
                onHoveredChanged: {
                    if (hovered)
                        barState.hoverButton(btButton, "components/widgets/PopoutBtWidget.qml");
                    else
                        barState.unhoverButton(btButton);
                }
            }
        }
    }
}
