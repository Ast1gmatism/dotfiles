import QtQuick
import qs.theme

Rectangle {
    id: root
    property Item target: null

    anchors.left: parent.left
    width: 3
    radius: width / 2
    color: Theme.accentColor
    opacity: target ? 1 : 0

    onTargetChanged: {
        if (!target)
            return;
        y = target.mapToItem(parent, 0, 0).y;
        height = target.height;
    }

    Behavior on y {
        enabled: root.opacity > 0
        NumberAnimation {
            duration: 250
            easing.type: Easing.OutCubic
        }
    }
    Behavior on height {
        enabled: root.opacity > 0
        NumberAnimation {
            duration: 250
            easing.type: Easing.OutCubic
        }
    }
    Behavior on opacity {
        NumberAnimation {
            duration: 150
        }
    }
}
