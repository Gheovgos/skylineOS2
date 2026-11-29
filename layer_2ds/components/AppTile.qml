import QtQuick 2.15
import QtGraphicalEffects 1.12

Item {
    id: tile

    property var pal
    property var app: null
    property bool selected: false

    signal clicked()

    readonly property real iconSize: Math.floor(Math.min(width * 0.74, height * 0.64))

    visible: app !== null

    Column {
        anchors.centerIn: parent
        spacing: Math.round(tile.height * 0.05)

        Rectangle {
            id: card
            anchors.horizontalCenter: parent.horizontalCenter
            width: tile.iconSize
            height: tile.iconSize
            radius: tile.iconSize * 0.22
            color: tile.pal.button
            scale: tile.selected ? 1.07 : (area.pressed ? 0.95 : 1.0)

            Behavior on scale {
                NumberAnimation { duration: 120 }
            }

            Image {
                id: icon
                anchors.fill: parent
                source: tile.app && tile.app.assets ? (tile.app.assets.tile || tile.app.assets.boxFront || "") : ""
                sourceSize.width: card.width
                sourceSize.height: card.height
                fillMode: Image.PreserveAspectCrop
                smooth: true
                asynchronous: true
                visible: false
            }

            Rectangle {
                id: iconMask
                anchors.fill: parent
                radius: card.radius
                antialiasing: true
                visible: false
            }

            OpacityMask {
                anchors.fill: parent
                source: icon
                maskSource: iconMask
                visible: icon.status === Image.Ready
            }

            Rectangle {
                anchors.fill: parent
                radius: card.radius
                color: "transparent"
                antialiasing: true
                border.width: Math.max(3, Math.round(tile.iconSize * 0.04))
                border.color: tile.pal.accent
                visible: tile.selected
            }
        }

        Text {
            width: Math.round(tile.width * 0.94)
            anchors.horizontalCenter: parent.horizontalCenter
            horizontalAlignment: Text.AlignHCenter
            text: tile.app ? tile.app.title : ""
            color: tile.pal.text
            elide: Text.ElideRight
            font.family: tile.pal.font
            font.pixelSize: Math.max(10, Math.round(tile.iconSize * 0.15))
        }
    }

    MouseArea {
        id: area
        anchors.fill: parent
        onClicked: tile.clicked()
    }
}