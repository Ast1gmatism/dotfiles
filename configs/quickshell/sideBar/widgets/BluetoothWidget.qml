import QtQuick
import qs.singletons
import qs.popups.content
import qs.components
import qs.theme

Widget {
    popup: BluetoothPopup {}

    StyleIcon {
        icon.source: {
            if (!Bluetooth.isEnabled)
                return Theme.iconsPath + "bluetooth/off.svg";
            if (Bluetooth.isConnected)
                return Theme.iconsPath + "bluetooth/connected.svg";
            return Theme.iconsPath + "bluetooth/on.svg";
        }
    }
}
