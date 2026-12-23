pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import qs.components.basic

Item {
    id: root
    implicitHeight: 40
    implicitWidth: styledText.width
    property bool healthy: false

    Timer {
        interval: 10000
        repeat: true
        triggeredOnStart: true
        running: visible
        onTriggered: {
            let xhr = new XMLHttpRequest();
            xhr.open("GET", "http://simboi.com");
            xhr.timeout = 10000;

            xhr.onload = () => root.healthy = xhr.status !== 0;
            xhr.onerror = () => root.healthy = false;
            xhr.ontimeout = () => root.healthy = false;

            xhr.send();
        }
    }

    StyledText {
        id: styledText
        anchors.centerIn: parent
        text: root.healthy ? '\udb81\udc8b up' : '\udb81\udc8f down'
        font.pixelSize: 18
        font.weight: 600
    }
}
