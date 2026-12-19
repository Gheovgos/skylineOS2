import QtQuick 2.15

Rectangle {
    id: root

    property var game: api.secondaryScreen ? api.secondaryScreen.game : null
    property int currentTab: 0

    readonly property bool dark: api.memory.get("Dark Mode") !== "No"
    readonly property string fontSetting: api.memory.has("Font") ? api.memory.get("Font") : "Nintendo"
    readonly property real barHeight: Math.round(height * 0.12)

    readonly property var tabs: [
        { icon: "\uf009", label: "Apps", page: "pages/AppsPage.qml" }
    ]

    function showTab() {
        pageLoader.setSource(tabs[currentTab].page, { "pal": pal });
    }

    color: pal.main

    focus: true

    Keys.onPressed: {
        if (event.isAutoRepeat || api.memory.get("Second Screen Paging") !== "Yes")
            return;
        if (!pageLoader.item || typeof pageLoader.item.pageBy !== "function")
            return;
        if (api.keys.isPrevPage(event)) {
            event.accepted = true;
            pageLoader.item.pageBy(-1);
        } else if (api.keys.isNextPage(event)) {
            event.accepted = true;
            pageLoader.item.pageBy(1);
        }
    }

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
            topMargin: Math.round(root.height * 0.03)
            horizontalCenter: parent.horizontalCenter
        }
        width: dock.width
        height: root.barHeight

        Rectangle {
            id: dock

            readonly property real pad: Math.round(height * 0.1)

            height: parent.height
            width: dockRow.width + pad * 2
            radius: height / 2
            color: pal.button

            Row {
                id: dockRow
                anchors.centerIn: parent
                spacing: dock.pad

                Repeater {
                    model: root.tabs

                    delegate: Rectangle {
                        id: tab

                        readonly property bool active: index === root.currentTab
                        readonly property real slot: dock.height - dock.pad * 2

                        width: active ? slot + label.implicitWidth + slot * 0.35 : slot
                        height: slot
                        radius: height / 2
                        color: active ? pal.accent : "transparent"
                        clip: true

                        Behavior on width {
                            NumberAnimation { duration: 180; easing.type: Easing.OutCubic }
                        }

                        Text {
                            id: icon
                            width: tab.slot
                            height: tab.slot
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                            text: modelData.icon
                            font.family: pal.iconFont
                            font.pixelSize: Math.round(tab.slot * 0.44)
                            color: tab.active ? "white" : pal.text
                            opacity: tab.active ? 1.0 : 0.65
                        }

                        Text {
                            id: label
                            anchors.left: icon.right
                            anchors.verticalCenter: parent.verticalCenter
                            text: modelData.label
                            font.family: pal.font
                            font.bold: true
                            font.pixelSize: Math.round(tab.slot * 0.36)
                            color: "white"
                            opacity: tab.active ? 1.0 : 0.0
                        }

                        MouseArea {
                            anchors.fill: parent
                            onClicked: root.currentTab = index
                        }
                    }
                }
            }
        }
    }

    Loader {
        id: pageLoader
        anchors {
            top: tabBar.bottom
            topMargin: Math.round(root.height * 0.01)
            left: parent.left
            right: parent.right
            bottom: parent.bottom
        }
    }
}