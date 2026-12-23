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

        StyledSeparator {}

        Repeater {
            model: Bluetooth.devices.values.filter(item => item.paired)

            BtDevice {}
        }

        StyledTextButton {
            leadingText.text: "Scan"
            trailingText.text: "\uf178"
            onTapped: {
                Bluetooth.defaultAdapter.discovering = true;
                root.push(scanMenuComponent);
            }
        }
    }

    component BtDevice: Item {
        required property BluetoothDevice modelData
        height: 30
        width: 300

        StyledText {
            id: deviceName
            anchors.verticalCenter: parent.verticalCenter
            anchors.left: parent.left
            anchors.right: devicePairButton.left
            text: {
                var deviceIcon;
                if (modelData.icon == "audio-card")
                    deviceIcon = "\udb81\udcc3 ";
                else if (modelData.icon == "audio-headphones")
                    deviceIcon = "\udb80\udecb ";
                else if (modelData.icon == "audio-headset")
                    deviceIcon = "\udb80\udece ";
                else if (modelData.icon == "camera-photo")
                    deviceIcon = "\udb80\udd00 ";
                else if (modelData.icon == "camera-video")
                    deviceIcon = "\uf03d ";
                else if (modelData.icon == "computer")
                    deviceIcon = "\udb80\uddc5 ";
                else if (modelData.icon == "input-gaming")
                    deviceIcon = "\udb82\udf82 ";
                else if (modelData.icon == "input-keyboard")
                    deviceIcon = "\udb80\udf0c ";
                else if (modelData.icon == "input-mouse")
                    deviceIcon = "\udb80\udf7d ";
                else if (modelData.icon == "input-tablet")
                    deviceIcon = "\udb81\udcf6 ";
                else if (modelData.icon == "modem")
                    deviceIcon = "\udb83\ude64 ";
                else if (modelData.icon == "multimedia-player")
                    deviceIcon = "\udb83\udc91 ";
                else if (modelData.icon == "network-wireless")
                    deviceIcon = "\udb81\udc69 ";
                else if (modelData.icon == "phone")
                    deviceIcon = "\udb80\udd1c ";
                else if (modelData.icon == "printer")
                    deviceIcon = "\udb81\udc2a ";
                else if (modelData.icon == "scanner")
                    deviceIcon = "\udb81\udeab ";
                else if (modelData.icon == "video-display")
                    deviceIcon = "\udb80\udf79 ";
                else
                    deviceIcon = "\udb83\udfb0 ";

                var deviceName;
                if (modelData.name != "")
                    deviceName = modelData.name;
                else
                    deviceName = modelData.address;

                if (!modelData.batteryAvailable)
                    return deviceIcon + deviceName;
                else {
                    var batteryIcon;
                    var percentage = Math.floor(modelData.battery * 100);
                    if (percentage > 95)
                        batteryIcon = " \ue0bd \udb80\udc79 ";
                    else if (percentage > 85)
                        batteryIcon = " \ue0bd \udb80\udc82 ";
                    else if (percentage > 75)
                        batteryIcon = " \ue0bd \udb80\udc81 ";
                    else if (percentage > 65)
                        batteryIcon = " \ue0bd \udb80\udc80 ";
                    else if (percentage > 55)
                        batteryIcon = " \ue0bd \udb80\udc7f ";
                    else if (percentage > 45)
                        batteryIcon = " \ue0bd \udb80\udc7e ";
                    else if (percentage > 35)
                        batteryIcon = " \ue0bd \udb80\udc7d ";
                    else if (percentage > 25)
                        batteryIcon = " \ue0bd \udb80\udc7c ";
                    else if (percentage > 15)
                        batteryIcon = " \ue0bd \udb80\udc7b ";
                    else if (percentage > 5)
                        batteryIcon = " \ue0bd \udb80\udc7a ";
                    else
                        batteryIcon = " \ue0bd \udb80\udc8e ";

                    return deviceIcon + deviceName + batteryIcon + percentage + "%";
                }
            }
        }

        Loader {
            id: deviceConnectButton
            active: modelData.paired
            anchors.verticalCenter: parent.verticalCenter
            anchors.right: parent.right
            height: active ? 22 : 0
            width: active ? 22 : 0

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

    Component {
        id: scanMenuComponent
        ScanMenu {}
    }

    component ScanMenu: Column {
        id: scanMenu
        spacing: 8

        StyledTextButton {
            leadingText.text: "\uf177 back"
            onTapped: {
                Bluetooth.defaultAdapter.discovering = false;
                root.pop();
            }
        }

        Repeater {
            model: Bluetooth.devices.values.filter(item => !item.paired)

            BtDevice {}
        }
    }
}
