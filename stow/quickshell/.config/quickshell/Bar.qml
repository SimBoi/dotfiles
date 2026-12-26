pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Shapes
import Quickshell
import qs.components.widgets
import qs.components.basic
import Quickshell.Wayland
import Quickshell.Hyprland

Scope {
    PanelWindow {
        id: barPanel
        anchors {
            top: true
            left: true
            right: true
        }
        exclusiveZone: dynamicBar.compactHeight
        color: "transparent"
        mask: Region {
            item: dynamicBar
            Region {
                item: dynamicPopoutPanel
            }
        }
        implicitHeight: Screen.height

        BarState {
            id: barState
        }

        Shape {
            id: dynamicPopoutPanel
            property real centerX: dynamicBar.x + dynamicBar.width / 2
            property real radius: 20
            anchors.bottom: dynamicBar.bottom
            height: dynamicPopoutLoader.height + 24
            width: dynamicPopoutLoader.width + 24
            x: centerX - width / 2

            ShapePath {
                fillColor: "black"
                strokeColor: "transparent"

                startX: -dynamicPopoutPanel.radius
                startY: 0

                PathLine {
                    x: dynamicPopoutPanel.width + dynamicPopoutPanel.radius
                    y: 0
                }
                PathArc {
                    x: dynamicPopoutPanel.width
                    y: Math.min(dynamicPopoutPanel.radius, dynamicPopoutPanel.height / 2)
                    radiusX: dynamicPopoutPanel.radius
                    radiusY: dynamicPopoutPanel.radius
                    direction: PathArc.Counterclockwise
                }
                PathLine {
                    x: dynamicPopoutPanel.width
                    y: dynamicPopoutPanel.height - Math.min(dynamicPopoutPanel.radius, dynamicPopoutPanel.height / 2)
                }
                PathArc {
                    x: dynamicPopoutPanel.width - dynamicPopoutPanel.radius
                    y: dynamicPopoutPanel.height
                    radiusX: dynamicPopoutPanel.radius
                    radiusY: dynamicPopoutPanel.radius
                }
                PathLine {
                    x: dynamicPopoutPanel.radius
                    y: dynamicPopoutPanel.height
                }
                PathArc {
                    x: 0
                    y: dynamicPopoutPanel.height - Math.min(dynamicPopoutPanel.radius, dynamicPopoutPanel.height / 2)
                    radiusX: dynamicPopoutPanel.radius
                    radiusY: dynamicPopoutPanel.radius
                }
                PathLine {
                    x: 0
                    y: Math.min(dynamicPopoutPanel.radius, dynamicPopoutPanel.height / 2)
                }
                PathArc {
                    x: -dynamicPopoutPanel.radius
                    y: 0
                    radiusX: dynamicPopoutPanel.radius
                    radiusY: dynamicPopoutPanel.radius
                    direction: PathArc.Counterclockwise
                }
            }

            Loader {
                id: dynamicPopoutLoader
                anchors.centerIn: parent
            }
        }

        Rectangle {
            id: dynamicBar
            property int compactHeight: 12
            property int expandedHeight: 56

            color: "black"
            implicitWidth: parent.width
            implicitHeight: compactHeight
            anchors.top: parent.top
            anchors.horizontalCenter: parent.horizontalCenter
        }

        Item {
            id: compactBarWidgets
            anchors.fill: dynamicBar
            visible: barState.state == BarState.Compact

            CompactBarClockWidget {
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.verticalCenter: parent.top
            }

            CompactBarWorkspacesWidget {
                anchors.verticalCenter: parent.top
                anchors.left: parent.left
                anchors.leftMargin: Screen.width / 9
            }

            CompactBarBatteryWidget {
                anchors.verticalCenter: parent.top
                anchors.right: parent.right
                anchors.rightMargin: Screen.width / 9
            }
        }

        Item {
            id: expandedBarWidgets
            anchors.fill: dynamicBar
            visible: barState.state != BarState.Compact

            Row {
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter
                layoutDirection: Qt.LeftToRight
                spacing: 8
                padding: spacing

                ExpandedBarServerHealthWidget {
                    anchors.verticalCenter: parent.verticalCenter
                }
                ExpandedBarWorkspacesWidget {
                    anchors.verticalCenter: parent.verticalCenter
                }
                ExpandedBarMediaWidget {
                    anchors.verticalCenter: parent.verticalCenter
                }
            }
            Row {
                anchors.centerIn: parent
                layoutDirection: Qt.LeftToRight
                spacing: 8
                padding: spacing

                ExpandedBarNotifsWidget {
                    anchors.verticalCenter: parent.verticalCenter
                }
                ExpandedBarClockWidget {
                    anchors.verticalCenter: parent.verticalCenter
                }
            }
            Row {
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter
                layoutDirection: Qt.RightToLeft
                spacing: 8
                padding: spacing

                ExpandedBarSystemMonitorWidget {
                    anchors.verticalCenter: parent.verticalCenter
                }
                ExpandedBarQuickSettingsWidget {
                    anchors.verticalCenter: parent.verticalCenter
                }
                ExpandedBarSystemTrayWidget {
                    anchors.verticalCenter: parent.verticalCenter
                }
            }
        }
    }

    PanelWindow {
        id: screenCorners
        property int implicitSize: 20

        color: "transparent"
        anchors {
            top: true
            left: true
            right: true
            bottom: true
        }
        exclusionMode: ExclusionMode.Ignore
        mask: Region {}

        RoundedCorner {
            corner: RoundedCorner.CornerEnum.TopLeft
            implicitSize: screenCorners.implicitSize
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.topMargin: dynamicBar.height
        }
        RoundedCorner {
            corner: RoundedCorner.CornerEnum.TopRight
            implicitSize: screenCorners.implicitSize
            anchors.top: parent.top
            anchors.right: parent.right
            anchors.topMargin: dynamicBar.height
        }
        RoundedCorner {
            corner: RoundedCorner.CornerEnum.BottomLeft
            implicitSize: screenCorners.implicitSize
            anchors.bottom: parent.bottom
            anchors.left: parent.left
        }
        RoundedCorner {
            corner: RoundedCorner.CornerEnum.BottomRight
            implicitSize: screenCorners.implicitSize
            anchors.bottom: parent.bottom
            anchors.right: parent.right
        }
    }
}
