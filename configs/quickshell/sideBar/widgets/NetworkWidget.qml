import QtQuick
import qs.singletons
import qs.components
import qs.popups.content
import qs.theme

Widget {
    popup: BluetoothPopup {} //FIXME: заглушка

    StyleIcon {
        icon.source: {
            if (!Network.isEnabled)
                return Theme.iconsPath + "wifi/off.svg";
            if (!Network.isConnected)
                return Theme.iconsPath + "wifi/none.svg";
            if (Network.signalStrength < 0.34)
                return Theme.iconsPath + "wifi/low.svg";
            if (Network.signalStrength < 0.67)
                return Theme.iconsPath + "wifi/medium.svg";
            return Theme.iconsPath + "wifi/high.svg";
        }
    }
}
