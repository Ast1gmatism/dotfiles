import QtQuick
import Quickshell
import qs.singletons
import qs.components

Widget {
    onClicked: Quickshell.execDetached(["hyprctl", "switchxkblayout", "current", "next"])

    StyleText {
        text: Keyboard.layout
    }
}
