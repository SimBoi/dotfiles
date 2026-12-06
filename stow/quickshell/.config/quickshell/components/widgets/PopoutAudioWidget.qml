pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import qs.components.basic
import Quickshell
import Quickshell.Services.Pipewire

StackView {
    id: root
    anchors.centerIn: parent
    implicitHeight: currentItem.implicitHeight
    implicitWidth: currentItem.implicitWidth

    PwObjectTracker {
        objects: Pipewire.nodes.values
    }

    component DefaultNodeCard: StyledButton {
        required property PwNode node
        implicitHeight: childrenRect.height + 24
        onClicked: root.push(changeNodeMenuComponent, {
            currentNode: node
        })

        StyledText {
            id: defaultNodeDescription
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.right: defaultNodeSwitch.left
            anchors.margins: 12
            text: (node.isSink ? "\udb81\udcc3 " : "\ued03 ") + node.description
        }

        StyledText {
            id: defaultNodeSwitch
            anchors.verticalCenter: defaultNodeDescription.verticalCenter
            anchors.right: parent.right
            anchors.margins: 12
            text: " \uf443"
        }

        StyledSlider {
            id: defaultNodeSlider
            anchors.top: defaultNodeDescription.bottom
            anchors.left: parent.left
            anchors.margins: 12
            implicitWidth: 268 - defaultNodeVolume.width
            value: node.audio.volume
            onMoved: node.audio.volume = defaultNodeSlider.value
        }

        StyledText {
            id: defaultNodeVolume
            anchors.right: parent.right
            anchors.verticalCenter: defaultNodeSlider.verticalCenter
            anchors.margins: 12
            text: Math.round(node.audio.volume * 100) + "%"
        }
    }

    Component {
        id: changeNodeMenuComponent

        Column {
            required property PwNode currentNode
            spacing: 8

            StyledTextButton {
                leadingText: "\uf177 back"
                onClicked: root.pop()
            }

            Repeater {
                model: Pipewire.nodes.values.filter(item => currentNode.isSink == item.isSink && !item.isStream && (item.isSink || item.audio))

                Loader {
                    required property PwNode modelData

                    sourceComponent: StyledTextButton {
                        leadingText: (modelData == currentNode ? "\udb81\udc3e " : "\udb81\udc3d ") + modelData.description
                        onClicked: {
                            if (currentNode.isSink)
                                Pipewire.preferredDefaultAudioSink = modelData;
                            else
                                Pipewire.preferredDefaultAudioSource = modelData;
                            root.pop();
                        }
                    }
                }
            }
        }
    }

    Component {
        id: volumeMixerMenu

        Column {
            spacing: 8

            StyledTextButton {
                leadingText: "\uf177 back"
                onClicked: root.pop()
            }

            Repeater {
                model: Pipewire.nodes.values.filter(item => item.isStream && item.audio)

                Loader {
                    required property PwNode modelData

                    sourceComponent: StyledButton {
                        implicitHeight: childrenRect.height + 24

                        StyledText {
                            id: streamName
                            anchors.top: parent.top
                            anchors.left: parent.left
                            anchors.right: parent.right
                            anchors.margins: 12
                            text: modelData.name
                        }

                        StyledSlider {
                            id: streamVolumeSlider
                            anchors.top: streamName.bottom
                            anchors.left: parent.left
                            anchors.margins: 12
                            implicitWidth: 268 - streamVolume.width
                            value: modelData.audio.volume
                            onMoved: modelData.audio.volume = streamVolumeSlider.value
                        }

                        StyledText {
                            id: streamVolume
                            anchors.right: parent.right
                            anchors.verticalCenter: streamVolumeSlider.verticalCenter
                            anchors.margins: 12
                            text: Math.round(modelData.audio.volume * 100) + "%"
                        }
                    }
                }
            }
        }
    }

    initialItem: Column {
        spacing: 8

        DefaultNodeCard {
            node: Pipewire.defaultAudioSink
        }

        DefaultNodeCard {
            node: Pipewire.defaultAudioSource
        }

        StyledSeparator {}

        StyledTextButton {
            leadingText: "\udb86\udc6b Volume Mixer"
            trailingText: "\uf178"
            onClicked: root.push(volumeMixerMenu)
        }
    }
}
