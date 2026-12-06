pragma ComponentBehavior: Bound
import QtQuick

StyledCard {
    id: root
    signal clicked()

    TapHandler {
        onTapped: root.clicked()
    }
}
