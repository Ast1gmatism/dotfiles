import QtQuick
import qs.singletons
import qs.components

Widget {
    onClicked: console.log("Clock clicked")

    StyleText {
        text: Qt.formatDateTime(Clock.time, "hh\nmm")
        font.weight: Font.DemiBold
    }
}
