pragma Singleton
pragma ComponentBehavior: Bound
import Quickshell
import Quickshell.Services.Notifications

Singleton {
    property var trackedCount: notifsServer.trackedNotifications.values.length
    property alias server: notifsServer

    NotificationServer {
        id: notifsServer
        keepOnReload: true
        inlineReplySupported: false
        bodyImagesSupported: false
        bodyHyperlinksSupported: false
        actionIconsSupported: false
        actionsSupported: false
        bodyMarkupSupported: false
        bodySupported: true
        persistenceSupported: true
        imageSupported: false

        onNotification: notification => {
            notification.tracked = true;
        }
    }
}
