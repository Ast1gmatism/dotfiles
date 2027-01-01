import QtQuick
import qs.components
import qs.popups.content
import qs.theme

Widget {
    popup: MenuPopup {}

    StyleIcon {
        icon.source: Theme.iconsPath + "cachyos.svg"
        icon.color: "transparent"
        icon.width: 26
        icon.height: 26
    }
}
