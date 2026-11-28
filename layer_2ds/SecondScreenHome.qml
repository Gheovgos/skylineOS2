import QtQuick 2.15

// Lower-screen companion for skylineOS2.
// Rendered by Pegasus through api.secondary (offscreen). This engine only sees
// `api`, so colors/fonts are read here again instead of using the theme's properties.
Rectangle {
    id: root

    // ---- Scale, so it looks the same on any secondary display size
    readonly property real u: Math.min(width, height) / 720

    // ---- Same palette as the main theme (theme.qml: themeLight / themeDark)
    readonly property bool dark: api.memory.get("Dark Mode") !== "No"
    readonly property color colMain: dark ? "#2D2D2D" : "#EBEBEB"
    readonly property color colText: dark ? "#FFFFFF" : "#2C2C2C"
    readonly property color colButton: dark ? "#515151" : "#FFFFFF"
    readonly property color colAccent: dark
        ? (api.memory.has("Accent Dark Mode") ? api.memory.get("Accent Dark Mode") : "#1d9bf3")
        : (api.memory.has("Accent Light Mode") ? api.memory.get("Accent Light Mode") : "#10AEBE")

    // ---- Data injected by the theme: api.secondary.game = <selected game>
    readonly property var game: api.secondary.game
    readonly property var shots: (game && game.assets && game.assets.screenshots) ? game.assets.screenshots : []
    readonly property string backdrop: game && game.assets
        ? (game.assets.background || (shots.length > 0 ? shots[0] : "")) : ""

    property int page: 0          // 0 = details, 1 = screenshots
    property int shotIndex: 0

    color: colMain
    focus: true

    onGameChanged: shotIndex = 0

    function nextPage() {
        page = (page + 1) % 2;
        toast.show(page === 0 ? "Details" : "Screenshots");
    }

    function formatTime(sec) {
        if (!sec || sec <= 0)
            return "-";
        var h = Math.floor(sec / 3600);
        var m = Math.floor((sec % 3600) / 60);
        return h > 0 ? (h + " h " + m + " min") : (m + " min");
    }

    // SELECT is delivered as a raw key code (0x10000A), it is not mapped in api.keys
    Keys.onPressed: {
        if (event.isAutoRepeat)
            return;
        if (event.key === 0x10000A || event.key === Qt.Key_Space) {
            event.accepted = true;
            nextPage();
        }
    }

    FontLoader { id: uiFont; source: "../assets/fonts/Nintendo_Switch_UI_Font.ttf" }
    FontLoader { id: iconFont; source: "../assets/fonts/fa-solid-900.ttf" }

    // ---- Background
    Image {
        anchors.fill: parent
        source: root.backdrop
        fillMode: Image.PreserveAspectCrop
        asynchronous: true
        opacity: 0.22
        visible: source != ""
    }

    // ---- Empty state
    Text {
        anchors.centerIn: parent
        visible: !root.game
        text: "No game selected"
        color: root.colText
        opacity: 0.6
        font.family: uiFont.name
        font.pixelSize: 36 * root.u
    }

    // ---- Content
    Item {
        id: content
        visible: !!root.game
        anchors {
            fill: parent
            margins: 32 * root.u
            bottomMargin: 110 * root.u
        }

        // Page 0: details
        Item {
            anchors.fill: parent
            visible: root.page === 0

            Rectangle {
                id: artFrame
                width: Math.min(content.width * 0.36, content.height * 0.70)
                height: width / 0.75
                radius: 16 * root.u
                color: root.colButton
                clip: true

                Image {
                    anchors.fill: parent
                    anchors.margins: 6 * root.u
                    source: root.game && root.game.assets ? (root.game.assets.boxFront || root.game.assets.tile || "") : ""
                    fillMode: Image.PreserveAspectFit
                    asynchronous: true
                }
            }

            Column {
                anchors {
                    left: artFrame.right
                    leftMargin: 32 * root.u
                    right: parent.right
                    top: parent.top
                }
                spacing: 12 * root.u

                Text {
                    width: parent.width
                    text: "SELECTED GAME"
                    color: root.colAccent
                    font.family: uiFont.name
                    font.pixelSize: 20 * root.u
                    font.letterSpacing: 2 * root.u
                }

                Text {
                    width: parent.width - 80 * root.u
                    text: root.game ? root.game.title : ""
                    color: root.colText
                    font.family: uiFont.name
                    font.pixelSize: 44 * root.u
                    wrapMode: Text.Wrap
                    maximumLineCount: 2
                    elide: Text.ElideRight
                }

                Text {
                    width: parent.width
                    visible: text !== ""
                    text: {
                        if (!root.game)
                            return "";
                        var parts = [];
                        if (root.game.developer) parts.push(root.game.developer);
                        if (root.game.publisher && root.game.publisher !== root.game.developer)
                            parts.push(root.game.publisher);
                        return parts.join("  /  ");
                    }
                    color: root.colText
                    opacity: 0.75
                    font.family: uiFont.name
                    font.pixelSize: 24 * root.u
                    elide: Text.ElideRight
                }

                Text {
                    width: parent.width
                    visible: text !== ""
                    text: {
                        if (!root.game)
                            return "";
                        var parts = [];
                        if (root.game.genre) parts.push(root.game.genre);
                        if (root.game.releaseYear > 0) parts.push(root.game.releaseYear);
                        if (root.game.players > 0)
                            parts.push(root.game.players + (root.game.players > 1 ? " players" : " player"));
                        return parts.join("  /  ");
                    }
                    color: root.colText
                    opacity: 0.75
                    font.family: uiFont.name
                    font.pixelSize: 24 * root.u
                    elide: Text.ElideRight
                }

                // Stats
                Row {
                    spacing: 12 * root.u
                    topPadding: 8 * root.u

                    Repeater {
                        model: [
                            { label: "PLAYED", value: root.game ? (root.game.playCount + "x") : "" },
                            { label: "PLAY TIME", value: root.game ? root.formatTime(root.game.playTime) : "" },
                            { label: "LAST PLAYED", value: (root.game && root.game.playCount > 0)
                                ? Qt.formatDate(root.game.lastPlayed, "d MMM yyyy") : "Never" }
                        ]

                        delegate: Rectangle {
                            width: 150 * root.u
                            height: 74 * root.u
                            radius: 12 * root.u
                            color: root.colButton

                            Column {
                                anchors.centerIn: parent
                                spacing: 4 * root.u

                                Text {
                                    anchors.horizontalCenter: parent.horizontalCenter
                                    text: modelData.label
                                    color: root.colAccent
                                    font.family: uiFont.name
                                    font.pixelSize: 14 * root.u
                                }
                                Text {
                                    anchors.horizontalCenter: parent.horizontalCenter
                                    text: modelData.value
                                    color: root.colText
                                    font.family: uiFont.name
                                    font.pixelSize: 22 * root.u
                                }
                            }
                        }
                    }
                }

                Text {
                    width: parent.width
                    text: root.game ? (root.game.summary || root.game.description || "") : ""
                    color: root.colText
                    opacity: 0.85
                    font.family: uiFont.name
                    font.pixelSize: 20 * root.u
                    wrapMode: Text.Wrap
                    maximumLineCount: 4
                    elide: Text.ElideRight
                }
            }

            // Favorite: a touch here changes real data, visible on the main screen too
            Rectangle {
                id: heart
                width: 64 * root.u
                height: width
                radius: width / 2
                anchors.right: parent.right
                anchors.top: parent.top
                color: root.game && root.game.favorite ? root.colAccent : root.colButton
                scale: heartArea.pressed ? 0.9 : 1.0

                Text {
                    anchors.centerIn: parent
                    text: "\uf004"
                    font.family: iconFont.name
                    font.pixelSize: 28 * root.u
                    color: root.game && root.game.favorite ? "white" : root.colText
                    opacity: root.game && root.game.favorite ? 1.0 : 0.5
                }

                MouseArea {
                    id: heartArea
                    anchors.fill: parent
                    anchors.margins: -12 * root.u
                    onClicked: {
                        if (root.game) {
                            root.game.favorite = !root.game.favorite;
                            toast.show(root.game.favorite ? "Added to favorites" : "Removed from favorites");
                        }
                    }
                }
            }
        }

        // Page 1: screenshots (tap = next)
        Item {
            anchors.fill: parent
            visible: root.page === 1

            Rectangle {
                anchors.fill: parent
                radius: 16 * root.u
                color: root.colButton
                clip: true

                Image {
                    anchors.fill: parent
                    anchors.margins: 8 * root.u
                    source: root.shots.length > 0 ? root.shots[root.shotIndex % root.shots.length] : ""
                    fillMode: Image.PreserveAspectFit
                    asynchronous: true
                }

                Text {
                    anchors.centerIn: parent
                    visible: root.shots.length === 0
                    text: "No screenshots"
                    color: root.colText
                    opacity: 0.6
                    font.family: uiFont.name
                    font.pixelSize: 30 * root.u
                }

                Text {
                    anchors.right: parent.right
                    anchors.bottom: parent.bottom
                    anchors.margins: 16 * root.u
                    visible: root.shots.length > 1
                    text: ((root.shotIndex % root.shots.length) + 1) + " / " + root.shots.length + "   (tap)"
                    color: root.colText
                    font.family: uiFont.name
                    font.pixelSize: 20 * root.u
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: if (root.shots.length > 1)
                        root.shotIndex = (root.shotIndex + 1) % root.shots.length
                }
            }
        }
    }

    // ---- Bottom bar: tabs (touch) + hint (SELECT)
    Row {
        id: tabs
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 44 * root.u
        spacing: 16 * root.u

        Repeater {
            model: ["Details", "Screenshots"]

            delegate: Rectangle {
                width: 220 * root.u
                height: 52 * root.u
                radius: height / 2
                color: root.page === index ? root.colAccent : root.colButton
                opacity: tabArea.pressed ? 0.7 : 1.0

                Text {
                    anchors.centerIn: parent
                    text: modelData
                    color: root.page === index ? "white" : root.colText
                    font.family: uiFont.name
                    font.pixelSize: 22 * root.u
                }

                MouseArea {
                    id: tabArea
                    anchors.fill: parent
                    onClicked: root.page = index
                }
            }
        }
    }

    Text {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 14 * root.u
        text: "SELECT: switch page"
        color: root.colText
        opacity: 0.55
        font.family: uiFont.name
        font.pixelSize: 16 * root.u
    }

    // ---- Small confirmation of the last input (handy to show input in videos)
    Rectangle {
        id: toast
        function show(text) {
            toastText.text = text;
            toastAnim.restart();
        }

        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: parent.top
        anchors.topMargin: 14 * root.u
        width: toastText.width + 40 * root.u
        height: 44 * root.u
        radius: height / 2
        color: root.colAccent
        opacity: 0

        Text {
            id: toastText
            anchors.centerIn: parent
            color: "white"
            font.family: uiFont.name
            font.pixelSize: 20 * root.u
        }

        SequentialAnimation {
            id: toastAnim
            NumberAnimation { target: toast; property: "opacity"; to: 1; duration: 120 }
            PauseAnimation { duration: 900 }
            NumberAnimation { target: toast; property: "opacity"; to: 0; duration: 300 }
        }
    }
}