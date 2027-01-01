import QtQuick
import qs.theme

Item {
    id: root

    default property alias content: holder.data
    property Component popup: null
    signal clicked
    signal rightClicked

    implicitWidth: Theme.sideBarWidth
    implicitHeight: holder.height + 8

    Item {
        id: holder
        anchors.centerIn: parent
        width: childrenRect.width
        height: childrenRect.height
    }

    MouseArea {
        id: mouse
        anchors.fill: parent
        hoverEnabled: true
        acceptedButtons: Qt.LeftButton | Qt.RightButton
        onClicked: event => {
            if (event.button === Qt.RightButton)
                root.rightClicked();
            else if (root.popup)
                mainPopup.toggle(root.popup, root);
            else
                root.clicked();
        }
        onEntered: mainPanel.hoveredWidget = root
        onExited: {
            if (mainPanel.hoveredWidget === root)
                mainPanel.hoveredWidget = null;
        }
    }
}
