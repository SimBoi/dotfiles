pragma ComponentBehavior: Bound
import QtQuick

StyledCard {
    id: root
    signal tapped()
    signal longPressed()

    TapHandler {
        gesturePolicy: TapHandler.ReleaseWithinBounds
        longPressThreshold: 0.2
        onTapped: root.tapped()
        onLongPressed: root.longPressed()
    }
}
