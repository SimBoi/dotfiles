pragma ComponentBehavior: Bound
import QtQuick

StyledCard {
    id: root
    signal tapped()

    TapHandler {
        onTapped: root.tapped()
    }
}
