import QtQuick 2.15

Item {
    id: battery

    property int level: 0
    property bool charging: false
    property color tint: "white"
    property color lowTint: "#EF4444"

    readonly property bool low: level <= 20 && !charging
    readonly property color activeTint: low ? lowTint : tint
    readonly property real capWidth: Math.max(2, Math.round(height * 0.14))
    readonly property real capGap: Math.max(1, Math.round(height * 0.06))
    readonly property real stroke: Math.max(1.5, Math.round(height * 0.09))
    readonly property real inset: stroke + Math.max(1, Math.round(height * 0.07))

    Rectangle {
        id: body
        anchors.verticalCenter: parent.verticalCenter
        width: battery.width - battery.capWidth - battery.capGap
        height: battery.height
        radius: height * 0.32
        color: "transparent"
        border.width: battery.stroke
        border.color: battery.activeTint

        Rectangle {
            x: battery.inset
            anchors.verticalCenter: parent.verticalCenter
            height: parent.height - battery.inset * 2
            width: Math.max(0, Math.round((parent.width - battery.inset * 2) * Math.min(100, Math.max(0, battery.level)) / 100))
            radius: height * 0.3
            color: battery.activeTint
            visible: width > 0
        }
    }

    Rectangle {
        x: body.width + battery.capGap
        anchors.verticalCenter: parent.verticalCenter
        width: battery.capWidth
        height: Math.round(body.height * 0.4)
        radius: width / 2
        color: battery.activeTint
    }
}