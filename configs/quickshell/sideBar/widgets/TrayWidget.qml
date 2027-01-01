import QtQuick
import Quickshell.Services.SystemTray
import qs.theme
import qs.components
import qs.popups.content

Column {
    id: root

    width: Theme.sideBarWidth
    spacing: 4

    Repeater {
        model: SystemTray.items

        Widget {
            id: trayItem
            required property var modelData

            popup: trayMenuComponent

            Component {
                id: trayMenuComponent
                TrayMenu {
                    menu: trayItem.modelData.menu
                    onCloseRequested: mainPopup.close()
                }
            }

            Component.onDestruction: {
                if (mainPopup.anchorItem === trayItem)
                    mainPopup.close();
            }

            Image {
                width: 20
                height: 20
                source: trayItem.modelData.icon
            }
        }
    }
}
