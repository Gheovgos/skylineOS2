import QtQuick 2.15

Rectangle {
    id: root

    property var game: api.secondary ? api.secondary.game : null
    property int currentTab: 0

    readonly property bool dark: api.memory.get("Dark Mode") !== "No"
    readonly property string fontSetting: api.memory.has("Font") ? api.memory.get("Font") : "Nintendo"
    readonly property real barHeight: Math.round(height * 0.12)

    readonly property var tabs: [
        { icon: "\uf009", page: "pages/AppsPage.qml" }
    ]

    function showTab() {
        pageLoader.setSource(tabs[currentTab].page, { "pal": pal });
    }

    color: pal.main

    onCurrentTabChanged: showTab()
    Component.onCompleted: showTab()

    QtObject {
        id: pal

        readonly property color main: root.dark ? "#2D2D2D" : "#EBEBEB"
        readonly property color text: root.dark ? "#FFFFFF" : "#2C2C2C"
        readonly property color button: root.dark ? "#515151" : "#FFFFFF"
        readonly property color accent: root.dark
            ? (api.memory.has("Accent Dark Mode") ? api.memory.get("Accent Dark Mode") : "#1d9bf3")
            : (api.memory.has("Accent Light Mode") ? api.memory.get("Accent Light Mode") : "#10AEBE")
        readonly property string font: uiFont.name
        readonly property string iconFont: iconFontLoader.name
    }

    FontLoader {
        id: uiFont
        source: {
            switch (root.fontSetting) {
            case "Custom":
                return "../assets/fonts/custom.ttf";
            case "System":
                return "";
            default:
                return "../assets/fonts/Nintendo_Switch_UI_Font.ttf";
            }
        }
    }

    FontLoader {
        id: iconFontLoader
        source: "../assets/fonts/fa-solid-900.ttf"
    }

    Image {
        anchors.fill: parent
        source: root.game && root.game.assets ? (root.game.assets.background || root.game.assets.screenshots[0] || "") : ""
        sourceSize: Qt.size(root.width, root.height)
        fillMode: Image.PreserveAspectCrop
        asynchronous: true
        opacity: 0.18
        visible: status === Image.Ready
    }

    Item {
        id: tabBar
        anchors {
            top: parent.top
            topMargin: Math.round(root.height * 0.025)
            left: parent.left
            right: parent.right
        }
        height: root.barHeight

        Row {
            id: tabRow
            anchors {
                left: parent.left
                leftMargin: Math.round(root.width * 0.04)
            }
            height: parent.height
            spacing: Math.round(root.width * 0.012)

            Repeater {
                model: root.tabs

                delegate: Rectangle {
                    readonly property bool active: index === root.currentTab

                    width: Math.round(root.width * 0.15)
                    height: active ? tabRow.height : Math.round(tabRow.height * 0.84)
                    y: tabRow.height - height
                    radius: height * 0.28
                    color: active ? pal.accent : pal.button

                    Behavior on height {
                        NumberAnimation { duration: 120 }
                    }

                    Text {
                        anchors.centerIn: parent
                        text: modelData.icon
                        font.family: pal.iconFont
                        font.pixelSize: Math.round(parent.height * 0.46)
                        color: parent.active ? "white" : pal.text
                        opacity: parent.active ? 1.0 : 0.7
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: root.currentTab = index
                    }
                }
            }
        }
    }

    Loader {
        id: pageLoader
        anchors {
            top: tabBar.bottom
            left: parent.left
            right: parent.right
            bottom: parent.bottom
        }
    }
}