import QtQuick
import QtQuick.Controls
import Quickshell
import Quickshell.Hyprland
import qs.theme

PanelWindow {
    id: root

    property Component component: null
    property Item anchorItem: null
    property real anchorCenterY: 0
    readonly property bool open: component !== null

    visible: open
    color: "transparent"
    anchors {
        left: true
        right: true
        top: true
        bottom: true
    }
    margins.left: Theme.sideBarWidth
    exclusionMode: ExclusionMode.Ignore
    mask: Region {
        item: background
    }

    property bool sidebarHovered: false

    GlobalShortcut {
        name: "popupClickOutside"
        onPressed: {
            if (root.open && !popupHover.hovered && !root.sidebarHovered)
                root.close();
        }
    }

    readonly property rect targetRect: {
        const gap = Theme.spacingS;
        const content = stack.currentItem;

        if (!open || !content)
            return Qt.rect(gap, anchorCenterY, 0, 0);

        const w = content.implicitWidth;
        const h = content.implicitHeight;
        const maxY = root.screen.height - h - gap;
        const y = Math.max(gap, Math.min(anchorCenterY - h / 2, maxY));
        return Qt.rect(gap, y, w, h);
    }

    property rect geometry: targetRect

    Behavior on geometry {
        enabled: root.open
        PropertyAnimation {
            duration: Theme.popupMorphDuration
            easing.type: Easing.OutQuint
        }
    }

    Rectangle {
        id: background
        x: root.geometry.x
        y: root.geometry.y
        width: root.geometry.width
        height: root.geometry.height

        color: Theme.glassContainer
        radius: Theme.popupBorderRadius
        border.width: Theme.popupBorderWidth
        border.color: Theme.glassBorder
        clip: true

        HoverHandler {
            id: popupHover
        }

        StackView {
            id: stack
            anchors.fill: parent

            replaceEnter: Transition {
                NumberAnimation {
                    property: "opacity"
                    from: 0
                    to: 1
                    duration: Theme.popupMorphDuration
                    easing.type: Easing.OutQuint
                }
            }
            replaceExit: Transition {
                NumberAnimation {
                    property: "opacity"
                    from: 1
                    to: 0
                    duration: Theme.popupMorphDuration
                    easing.type: Easing.OutQuint
                }
            }
        }
    }

    function toggle(newComponent, item) {
        if (component === newComponent && anchorItem === item)
            close();
        else
            show(newComponent, item);
    }

    function show(newComponent, item) {
        const wasOpen = open;

        anchorItem = item;
        anchorCenterY = item.mapToItem(null, 0, item.height / 2).y;
        component = newComponent;

        if (wasOpen)
            stack.replace(newComponent);
        else
            stack.push(newComponent, StackView.Immediate);
    }

    function close() {
        component = null;
        anchorItem = null;
        stack.clear(StackView.Immediate);
    }
}
