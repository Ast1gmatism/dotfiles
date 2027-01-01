import Quickshell
import QtQuick
import qs.sideBar.containers
import qs.components
import qs.theme
import qs.popups

PanelWindow {
    id: mainPanel
    color: Theme.glassPanel
    readonly property bool hovered: sidebarHover.hovered
    property Item hoveredWidget: null
    HoverHandler {
        id: sidebarHover
    }

    anchors {
        top: true
        left: true
        bottom: true
    }
    implicitWidth: Theme.sideBarWidth

    Top {
        anchors {
            top: parent.top
            left: parent.left
            right: parent.right
        }
    }

    Center {
        anchors {
            centerIn: parent
            left: parent.left
            right: parent.right
        }
    }

    Bottom {
        anchors {
            bottom: parent.bottom
            left: parent.left
            right: parent.right
        }
    }
    HoverIndicator {                    // после Top, Center и Bottom
        target: mainPanel.hoveredWidget ?? mainPopup.anchorItem
    }

    MainPopup {
        id: mainPopup
        sidebarHovered: mainPanel.hovered
    }
}
