pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import qs.components.basic
import Quickshell
import Quickshell.Bluetooth

StackView {
    id: root
    implicitHeight: currentItem.implicitHeight
    implicitWidth: currentItem.implicitWidth

    initialItem: Column {
        spacing: 8

        Item {
            height: childrenRect.height
            implicitWidth: 300

            StyledText {
                anchors.left: parent.left
                text: "\udb80\udcaf Bluetooth"
            }

            StyledSwitch {
                anchors.right: parent.right
                switchedOn: Bluetooth.defaultAdapter.enabled
                onTapped: Bluetooth.defaultAdapter.enabled = !Bluetooth.defaultAdapter.enabled
            }
        }

        Repeater {
            model: Bluetooth.devices

            Item {
                required property BluetoothDevice modelData
                height: 30
                width: 300

                Image {
                    id: deviceIcon
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.left: parent.left
                    height: 22
                    width: 22
                    sourceSize.width: width
                    sourceSize.height: height
                    source: Quickshell.iconPath(modelData.icon)
                }

                StyledText {
                    id: deviceName
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.left: deviceIcon.right
                    anchors.leftMargin: 8
                    text: {
                        if (!modelData.batteryAvailable)
                            modelData.deviceName;
                        else {
                            var percentage = Math.floor(modelData.battery * 100);
                            if (percentage > 95)
                                modelData.deviceName + " \ue0bd \udb80\udc79 " + percentage + "%";
                            else if (percentage > 85)
                                modelData.deviceName + " \ue0bd \udb80\udc82 " + percentage + "%";
                            else if (percentage > 75)
                                modelData.deviceName + " \ue0bd \udb80\udc81 " + percentage + "%";
                            else if (percentage > 65)
                                modelData.deviceName + " \ue0bd \udb80\udc80 " + percentage + "%";
                            else if (percentage > 55)
                                modelData.deviceName + " \ue0bd \udb80\udc7f " + percentage + "%";
                            else if (percentage > 45)
                                modelData.deviceName + " \ue0bd \udb80\udc7e " + percentage + "%";
                            else if (percentage > 35)
                                modelData.deviceName + " \ue0bd \udb80\udc7d " + percentage + "%";
                            else if (percentage > 25)
                                modelData.deviceName + " \ue0bd \udb80\udc7c " + percentage + "%";
                            else if (percentage > 15)
                                modelData.deviceName + " \ue0bd \udb80\udc7b " + percentage + "%";
                            else if (percentage > 5)
                                modelData.deviceName + " \ue0bd \udb80\udc7a " + percentage + "%";
                            else
                                modelData.deviceName + " \ue0bd \udb80\udc8e " + percentage + "%";
                        }
                    }
                }

                Loader {
                    id: deviceConnectButton
                    active: modelData.paired
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.right: parent.right
                    height: 22
                    width: 22

                    StyledTextButton {
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.right: parent.right
                        width: parent.width
                        height: parent.height
                        centered: true
                        color: "transparent"
                        leadingText.text: modelData.connected ? "\udb81\udea6" : "\udb81\udea5"
                        onTapped: modelData.connected ? modelData.disconnect() : modelData.connect()
                    }
                }

                StyledTextButton {
                    id: devicePairButton
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.right: deviceConnectButton.left
                    implicitWidth: 22
                    implicitHeight: 22
                    centered: true
                    color: "transparent"
                    leadingText.text: {
                        if (modelData.pairing)
                            "\udb81\udf3a";
                        else if (modelData.paired)
                            "\udb82\ude79";
                        else
                            "\udb81\udc15";
                    }
                    onTapped: {
                        if (modelData.pairing)
                            modelData.cancelPairing();
                        else if (modelData.paired)
                            modelData.forget();
                        else
                            modelData.pair();
                    }
                }
            }
        }
    }
}
