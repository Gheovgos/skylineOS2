import QtQuick 2.15
import QtGraphicalEffects 1.12
import "../layer_home"

Row {
    id: statusIcons

    property color textColor: theme.text
    property real textScale: 0.026
    property real iconScale: 0.0433

    readonly property bool hasBattery: !isNaN(api.device.batteryPercent)
    readonly property int batteryLevel: hasBattery ? parseInt(api.device.batteryPercent * 100) : 0
    readonly property int textSize: Math.round(screenheight * textScale)
    readonly property int iconSize: Math.round(screenheight * iconScale)
    readonly property string timeFormat: settings.timeFormat === "12hr" ? "h:mm AP" : "hh:mm"

    function refresh() {
        clock.text = Qt.formatTime(new Date(), timeFormat);
    }

    onTimeFormatChanged: refresh()

    spacing: vpx(16)

    Text {
        id: clock
        anchors.verticalCenter: parent.verticalCenter
        color: statusIcons.textColor
        font.family: titleFont.name
        font.bold: true
        font.pixelSize: statusIcons.textSize

        Timer {
            interval: 30000
            repeat: true
            running: true
            triggeredOnStart: true
            onTriggered: statusIcons.refresh()
        }
    }

    Text {
        anchors.verticalCenter: parent.verticalCenter
        text: statusIcons.batteryLevel + "%"
        visible: statusIcons.hasBattery && showPercent
        color: statusIcons.textColor
        font.family: titleFont.name
        font.bold: true
        font.pixelSize: statusIcons.textSize
    }

    Image {
        id: chargingIcon
        anchors.verticalCenter: parent.verticalCenter
        height: Math.round(statusIcons.iconSize * 0.8)
        width: height * 0.7
        fillMode: Image.PreserveAspectFit
        source: "../assets/images/charging.svg"
        sourceSize.width: 64
        sourceSize.height: 64
        smooth: true
        visible: statusIcons.hasBattery && api.device.batteryCharging && statusIcons.batteryLevel < 99
        layer.enabled: true
        layer.effect: ColorOverlay {
            color: statusIcons.textColor
            antialiasing: true
            cached: true
        }
    }

    BatteryIcon {
        anchors.verticalCenter: parent.verticalCenter
        width: statusIcons.iconSize
        height: Math.round(width / 1.9)
        level: statusIcons.batteryLevel
        charging: api.device.batteryCharging
        tint: statusIcons.textColor
        visible: statusIcons.hasBattery
    }

    Image {
        anchors.verticalCenter: parent.verticalCenter
        width: Math.round(statusIcons.iconSize * 0.9)
        height: width
        fillMode: Image.PreserveAspectFit
        source: "../assets/images/navigation/wifi.svg"
        sourceSize.width: 64
        sourceSize.height: 64
        visible: settings.showWifi === "Yes"
        layer.enabled: true
        layer.effect: ColorOverlay {
            color: statusIcons.textColor
            antialiasing: true
            cached: true
        }
    }
}