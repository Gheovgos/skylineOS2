import QtQuick 2.15
import QtGraphicalEffects 1.12
import "../layer_home"

Row {
    id: statusIcons

    property color textColor: theme.text
    property real textScale: 0.026
    property real iconScale: 0.0433
    property int debugLevel: -1
    property bool debugCharging: false

    readonly property bool hasBattery: debugLevel >= 0 || !isNaN(api.device.batteryPercent)
    readonly property int batteryLevel: debugLevel >= 0 ? debugLevel : (hasBattery ? parseInt(api.device.batteryPercent * 100) : 0)
    readonly property bool isCharging: debugCharging || api.device.batteryCharging
    readonly property int textSize: Math.round(screenheight * textScale)
    readonly property int iconSize: Math.round(screenheight * iconScale)
    readonly property string timeFormat: settings.timeFormat === "12hr" ? "h:mm AP" : "hh:mm"
    readonly property color chargeColor: /^#([0-9a-fA-F]{6}|[0-9a-fA-F]{8})$/.test(settings.chargingColor) ? settings.chargingColor : "#4CD964"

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

    Text {
        anchors.verticalCenter: parent.verticalCenter
        text: statusIcons.batteryLevel + "%"
        visible: statusIcons.hasBattery && showPercent
        color: statusIcons.textColor
        font.family: titleFont.name
        font.bold: true
        font.pixelSize: statusIcons.textSize
    }

    BatteryIcon {
        anchors.verticalCenter: parent.verticalCenter
        width: statusIcons.iconSize
        height: Math.round(width / 1.9)
        level: statusIcons.batteryLevel
        charging: statusIcons.isCharging
        tint: statusIcons.textColor
        chargingTint: statusIcons.chargeColor
        visible: statusIcons.hasBattery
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
        visible: statusIcons.hasBattery && statusIcons.isCharging && statusIcons.batteryLevel < 99
        layer.enabled: true
        layer.effect: ColorOverlay {
            color: statusIcons.chargeColor
            antialiasing: true
            cached: true
        }
    }
}