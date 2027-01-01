import QtQuick
import qs.theme
import qs.components
import qs.sideBar.widgets

Item {
    readonly property int pad: Theme.containerPadding
    height: outer.height + pad

    ContainerShape {
        anchors.fill: parent
        curveTop: true
    }

    Column {
        id: outer
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        spacing: 4

        TrayWidget {}

        Item {
            width: parent.width
            height: inner.height + pad * 2

            ContainerShape {
                anchors.fill: parent
                curveTop: true
                fillColor: Theme.glassGroup
            }

            Column {
                id: inner
                anchors.bottom: parent.bottom
                anchors.bottomMargin: pad
                anchors.horizontalCenter: parent.horizontalCenter

                KeyboardWidget {}
                NetworkWidget {}
                BluetoothWidget {}
                VolumeWidget {}
                PowerWidget {}
            }
        }
    }
}
