import QtQuick
import QtQuick.Shapes
import qs.theme

Shape {
    id: root
    property bool curveTop: false
    property bool curveBottom: false
    property color fillColor: Theme.glassContainer

    preferredRendererType: Shape.CurveRenderer

    ShapePath {
        fillColor: root.fillColor
        strokeColor: Theme.glassBorder
        strokeWidth: 1

        PathSvg {
            path: {
                const w = root.width, h = root.height, r = w / 2;
                const top = root.curveTop ? `M 0 ${-r} Q 0 0 ${r} 0 Q ${w} 0 ${w} ${r}` : `M 0 0 L ${w} 0`;
                const bottom = root.curveBottom ? `L ${w} ${h - r} Q ${w} ${h} ${r} ${h} Q 0 ${h} 0 ${h + r}` : `L ${w} ${h} L 0 ${h}`;
                return `${top} ${bottom}`;
            }
        }
    }
}
