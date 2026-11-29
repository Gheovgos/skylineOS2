import QtQuick 2.15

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
            radius: tile.iconSize * 0.2
            color: tile.pal.button
            border.width: tile.selected ? Math.max(3, Math.round(tile.iconSize * 0.04)) : 0
            border.color: tile.pal.accent
            scale: tile.selected ? 1.07 : (area.pressed ? 0.95 : 1.0)

            Behavior on scale {
                NumberAnimation { duration: 120 }
            }

            Image {
                anchors.fill: parent
                anchors.margins: Math.round(tile.iconSize * 0.1)
                source: tile.app && tile.app.assets ? (tile.app.assets.tile || tile.app.assets.boxFront || "") : ""
                sourceSize.width: card.width
                sourceSize.height: card.height
                fillMode: Image.PreserveAspectFit
                asynchronous: true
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