import QtQuick 2.15

Item {
    id: battery

    property int level: 0
    property bool charging: false
    property color tint: "white"
    property color lowTint: "#EF4444"

    readonly property bool low: level <= 15 && !charging
    readonly property color activeTint: low ? lowTint : tint
    readonly property real stroke: Math.max(1.5, height * 0.1)
    readonly property real pad: Math.max(1, height * 0.08)
    readonly property real nubWidth: Math.max(2, height * 0.16)

    Rectangle {
        id: body
        width: battery.width - battery.nubWidth
        height: battery.height
        radius: height * 0.2
        color: "transparent"
        border.width: battery.stroke
        border.color: battery.activeTint

        Rectangle {
            x: battery.stroke + battery.pad
            anchors.verticalCenter: parent.verticalCenter
            height: parent.height - (battery.stroke + battery.pad) * 2
            width: Math.max(0, Math.round((parent.width - (battery.stroke + battery.pad) * 2) * Math.min(100, Math.max(0, battery.level)) / 100))
            radius: height * 0.2
            color: battery.activeTint
            visible: width > 0
        }
    }

    Rectangle {
        x: body.width - battery.stroke
        anchors.verticalCenter: parent.verticalCenter
        width: battery.nubWidth + battery.stroke
        height: Math.round(body.height * 0.4)
        radius: battery.nubWidth * 0.5
        color: battery.activeTint
    }
}