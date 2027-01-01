import QtQuick
import qs.theme
import qs.components
import qs.sideBar.widgets

Item {
    readonly property int pad: Theme.containerPadding
    height: outer.height + pad

    ContainerShape {
        anchors.fill: parent
        curveBottom: true
    }

    Column {
        id: outer
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        spacing: pad

        Item {
            width: parent.width
            height: inner.height + pad * 2

            ContainerShape {
                anchors.fill: parent
                curveBottom: true
                fillColor: Theme.glassGroup
            }

            Column {
                id: inner
                anchors.top: parent.top
                anchors.topMargin: pad
                anchors.horizontalCenter: parent.horizontalCenter
                spacing: pad

                MenuWidget {}
                WorkspacesWidget {}
            }
        }
        Column {
            anchors.horizontalCenter: parent.horizontalCenter

            AudioWidget {}
        }
    }
}
