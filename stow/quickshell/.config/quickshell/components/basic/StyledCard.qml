pragma ComponentBehavior: Bound
import QtQuick

Rectangle {
    id: root
    color: "grey"
    implicitHeight: 30
    implicitWidth: 300
    radius: height <= 40 ? 100 : 12
}
