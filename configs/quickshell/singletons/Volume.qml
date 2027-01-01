pragma Singleton
import Quickshell
import Quickshell.Services.Pipewire

Singleton {
    id: root
    PwObjectTracker {
        objects: [Pipewire.defaultAudioSink]
    }

    property var audioSink: Pipewire.defaultAudioSink?.audio ?? null

    property int volume: audioSink ? Math.round(audioSink.volume * 100) : 0
    property bool isMuted: audioSink?.muted ?? false

    signal volumeAdjusted(int value)
    readonly property bool ready: Pipewire.defaultAudioSink?.ready ?? false
    property int _last: -1

    function _sync() {
        if (!ready) {
            _last = -1;
            return;
        }
        if (_last !== -1 && volume !== _last)
            volumeAdjusted(volume);
        _last = volume;
    }

    onReadyChanged: _sync()
    onVolumeChanged: _sync()
}
