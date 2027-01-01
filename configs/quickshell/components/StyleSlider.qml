import QtQuick
import qs.theme

Item {
    id: root
    implicitWidth: 52 //TODO: Theme
    implicitHeight: 180

    property real value: 0
    property color accent: "white"
    property string icon: ""
    signal moved(real newValue)

    property real dragValue: 0
    readonly property real shownValue: mouse.pressed ? dragValue : value

    component Label: Item {
        property color tint
        property string glyph
        property real ratio

        Text {
            anchors.top: parent.top
            anchors.topMargin: 12
            anchors.horizontalCenter: parent.horizontalCenter
            text: Math.round(parent.ratio * 100) + "%"
            color: parent.tint
            font.family: Theme.fontFamily
            font.pixelSize: 16
            font.bold: true
        }

        Text {
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 12
            anchors.horizontalCenter: parent.horizontalCenter
            text: parent.glyph
            color: parent.tint
            font.family: Theme.fontFamily
            font.pixelSize: Theme.iconL
        }
    }

    Rectangle {
        anchors.fill: parent
        radius: 16
        color: "#1f1f1f"
    }

    Label {
        anchors.fill: parent
        tint: root.accent
        glyph: root.icon
        ratio: root.shownValue
    }

    Item {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        height: root.shownValue * root.height
        clip: true

        Behavior on height {
            enabled: !mouse.pressed
            NumberAnimation {
                duration: 120
                easing.type: Easing.OutCubic
            }
        }

        Rectangle {
            id: fill
            anchors.bottom: parent.bottom
            width: root.width
            height: root.height
            radius: 16
            color: root.accent
        }

        Label {
            ratio: root.shownValue
            anchors.fill: fill
            tint: "black"
            glyph: root.icon
        }
    }

    MouseArea {
        id: mouse
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor

        onPressed: event => update(event.y)
        onPositionChanged: event => update(event.y)

        function update(y) {
            root.dragValue = Math.max(0, Math.min(1, 1 - y / root.height));
            root.moved(root.dragValue);
        }
    }
}
