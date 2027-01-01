import QtQuick
import qs.singletons
import qs.popups.content
import qs.components
import qs.theme

Widget {
    popup: VolumePopup {}

    StyleIcon {
        icon.source: {
            if (!Volume.audioSink)
                return "";
            if (Volume.isMuted)
                return Theme.iconsPath + "volume/mute.svg";
            if (Volume.volume === 0)
                return Theme.iconsPath + "volume/none.svg";
            if (Volume.volume <= 50)
                return Theme.iconsPath + "volume/low.svg";
            return Theme.iconsPath + "volume/high.svg";
        }
    }
}
