pragma ComponentBehavior: Bound
import QtQuick

StyledCard {
    id: root
    signal tapped()

    TapHandler {
        gesturePolicy: TapHandler.ReleaseWithinBounds
        onTapped: root.tapped()
    }
}
