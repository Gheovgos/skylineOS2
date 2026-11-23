import QtQuick 2.15
import QtQuick.Window 2.15

Rectangle {
    color: "#101014"
    Image { source: api.current.game.assets.boxFront
            anchors.centerIn: parent; fillMode: Image.PreserveAspectFit }
    Text  { text: api.current.game.title; color: "#fff"
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom; anchors.margins: 24 }
}