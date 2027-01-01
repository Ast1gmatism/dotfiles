import QtQuick
import qs.theme
import qs.components
import qs.sideBar.widgets

Item {
    readonly property int pad: Theme.containerPadding
    height: inner.height + pad * 2

    ContainerShape {
        anchors.fill: parent
        curveTop: true
        curveBottom: true
    }

    ClockWidget {
        id: inner
        anchors.centerIn: parent
    }
}
