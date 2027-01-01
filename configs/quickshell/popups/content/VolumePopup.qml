import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import qs.theme
import qs.components

Item {
    id: root

    implicitWidth: slidersSection.implicitWidth + 2 * Theme.spacingS
    implicitHeight: slidersSection.implicitHeight + 2 * Theme.spacingS

    // ── Данные ───────────────────────────────────────────────────────────────
    property real volumeLevel: 65
    property bool isMuted: false
    property string outputDevice: "Speakers"

    // ── Константы ────────────────────────────────────────────────────────────
    readonly property real buttonHeight: 36
    readonly property real columnSpacing: 12

    // ─────────────────────────────────────────────────────────────────────────
    GlassSection {
        id: slidersSection
        anchors.centerIn: parent

        Layout.fillHeight: true

        RowLayout {
            anchors.centerIn: parent
            anchors.margins: 16
            spacing: 16

            // ═══════════════ Левая колонка (Слайдер громкости) ═══════════════

            ColumnLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                spacing: 8

                // Slider {
                //     id: volumeSlider
                //     Layout.fillHeight: true
                //     Layout.preferredWidth: 24
                //     Layout.alignment: Qt.AlignHCenter

                //     orientation: Qt.Vertical
                //     from: 100
                //     to: 0
                //     value: root.volumeLevel
                //     padding: 0
                //     enabled: !root.isMuted

                //     onValueChanged: root.volumeLevel = value

                //     background: Rectangle {
                //         x: volumeSlider.availableWidth / 2 - width / 2
                //         width: 6
                //         height: volumeSlider.availableHeight
                //         radius: 3
                //         color: Theme.hoverFillColor

                //         Rectangle {
                //             width: parent.width
                //             height: (1 - volumeSlider.visualPosition) * parent.height
                //             y: parent.height - height
                //             radius: 3
                //             color: root.isMuted ? Theme.disabledTextColor : Theme.volumeColor
                //         }
                //     }

                //     handle: Rectangle {
                //         x: (volumeSlider.availableWidth - width) / 2
                //         y: volumeSlider.visualPosition * (volumeSlider.availableHeight - height)
                //         width: 14
                //         height: 14
                //         radius: 7
                //         color: volumeSlider.pressed ? Theme.volumeColor : Theme.foregroundColor
                //         border.color: root.isMuted ? Theme.foregroundColor : Theme.volumeColor
                //         border.width: 1
                //     }
                // }
                StyleSlider {}
            }
        }
    }
}
