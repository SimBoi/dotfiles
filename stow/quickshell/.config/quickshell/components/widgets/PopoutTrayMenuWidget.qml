pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import qs.components.basic
import Quickshell

StackView {
    id: root
    required property QsMenuHandle qsMenuHandle
    anchors.centerIn: parent
    implicitHeight: currentItem.implicitHeight
    implicitWidth: currentItem.implicitWidth

    Component {
        id: trayMenuComponent
        TrayMenu {}
    }

    component TrayMenu: Column {
        id: trayMenu
        required property QsMenuHandle qsMenuHandle
        property bool showBackButton: false
        spacing: 8

        QsMenuOpener {
            id: menuOpener
            menu: trayMenu.qsMenuHandle
        }

        Loader {
            active: showBackButton

            sourceComponent: StyledTextButton {
                leadingText: "\uf177 back"
                onClicked: root.pop()
            }
        }

        Repeater {
            model: menuOpener.children

            Loader {
                required property QsMenuEntry modelData

                sourceComponent: {
                    if (modelData.isSeparator)
                        return separatorComponent;

                    switch (modelData.buttonType) {
                    case QsMenuButtonType.None:
                        return buttonComponent;
                    case QsMenuButtonType.CheckBox:
                        return checkBoxComponent;
                    case QsMenuButtonType.RadioButton:
                        return radioButtonComponent;
                    default:
                        return null;
                    }
                }

                Component {
                    id: buttonComponent
                    StyledTextButton {
                        leadingText: modelData.text
                        trailingText: modelData.hasChildren ? "\uf178" : ""
                        onClicked: {
                            if (modelData.hasChildren)
                                root.push(trayMenuComponent, {
                                    showBackButton: true,
                                    qsMenuHandle: modelData
                                });
                            else
                                modelData.triggered();
                        }
                    }
                }

                Component {
                    id: checkBoxComponent
                    StyledTextButton {
                        leadingText: {
                            switch (modelData.checkState) {
                            case 0:
                                return "\udb80\udd2e" + modelData.text;
                            case 1:
                                return "\udb82\udc56" + modelData.text;
                            case 2:
                                return "\udb80\udd32" + modelData.text;
                            }
                        }
                        onClicked: modelData.triggered()
                    }
                }

                Component {
                    id: radioButtonComponent
                    StyledTextButton {
                        leadingText: {
                            switch (modelData.checkState) {
                            case 0:
                                return "\udb81\udc3d" + modelData.text;
                            case 2:
                                return "\udb81\udc3e" + modelData.text;
                            }
                        }
                        onClicked: modelData.triggered()
                    }
                }

                Component {
                    id: separatorComponent
                    StyledSeparator {
                    }
                }
            }
        }
    }

    initialItem: TrayMenu {
        qsMenuHandle: root.qsMenuHandle
        showBackButton: false
    }
}
