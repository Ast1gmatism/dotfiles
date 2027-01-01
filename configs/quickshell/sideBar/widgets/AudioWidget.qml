import QtQuick
import qs.theme

Item {
    id: root
    // TODO: мокап, позже Audio Hub с живым визуализатором
    implicitWidth: 24
    implicitHeight: bars.implicitHeight

    Column {
        id: bars
        anchors.horizontalCenter: parent.horizontalCenter
        spacing: 2

        Repeater {
            model: [12, 20, 8, 16, 22, 10, 18, 6, 14, 9]

            Rectangle {
                required property int modelData

                width: modelData
                height: 2
                radius: 1
                color: Theme.foregroundColor
            }
        }
    }

    TapHandler {
        onTapped: console.log("Under construction!") // TODO: подключить AudioHub
    }
}
