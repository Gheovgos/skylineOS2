import QtQuick 2.15
import "../components"

Item {
    id: page

    property var pal
    readonly property string collectionName: "Android"

    function clampSetting(key, fallback, min, max) {
        var value = parseInt(api.memory.get(key));
        if (isNaN(value))
            return fallback;
        return Math.max(min, Math.min(max, value));
    }

    function findAppsCollection() {
        var collections = api.collections;
        var wanted = collectionName.toLowerCase();
        var fallback = null;
        for (var i = 0; i < collections.count; i++) {
            var candidate = collections.get(i);
            if (candidate.name === collectionName)
                return candidate;
            if (!fallback && (candidate.name.toLowerCase() === wanted || candidate.shortName.toLowerCase() === wanted))
                fallback = candidate;
        }
        return fallback;
    }

    function pageBy(delta) {
        pager.currentIndex = Math.max(0, Math.min(page.pageCount - 1, pager.currentIndex + delta));
    }

    readonly property int columns: clampSetting("Second Screen Apps Columns", 4, 1, 8)
    readonly property int rows: clampSetting("Second Screen Apps Rows", 2, 1, 6)
    readonly property int pageSize: columns * rows

    readonly property var appsCollection: findAppsCollection()
    readonly property var appsModel: appsCollection ? appsCollection.games : null
    readonly property int appCount: appsModel ? appsModel.count : 0
    readonly property int pageCount: Math.max(1, Math.ceil(appCount / pageSize))

    property int selectedIndex: -1
    readonly property var selectedApp: (appsModel && selectedIndex >= 0 && selectedIndex < appCount) ? appsModel.get(selectedIndex) : null

    readonly property real sideWidth: Math.round(width * 0.09)
    readonly property real footerHeight: Math.round(height * 0.15)
    readonly property real dotsHeight: Math.round(height * 0.06)

    readonly property real cellWidth: Math.floor(viewport.width / columns)
    readonly property real cellHeight: Math.floor(viewport.height / rows)
    readonly property real gridOffsetX: Math.floor((viewport.width - cellWidth * columns) / 2)
    readonly property real gridOffsetY: Math.floor((viewport.height - cellHeight * rows) / 2)

    onAppsModelChanged: selectedIndex = -1

    Component.onCompleted: {
        console.log("AppsPage model:", appCount, pageCount, columns, rows);
        if (appCount > 0) {
            var g = appsModel.get(0);
            console.log("AppsPage first:", g.title, "|", g.assets.tile, "|", g.assets.boxFront, "|", g.assets.logo);
        }
    }

    onCellHeightChanged: console.log("AppsPage size:", width, height, viewport.width, viewport.height, cellWidth, cellHeight)

    Item {
        id: viewport
        anchors {
            top: parent.top
            left: parent.left
            leftMargin: page.sideWidth
            right: parent.right
            rightMargin: page.sideWidth
            bottom: dots.top
        }

        ListView {
            id: pager
            anchors.fill: parent
            clip: true
            orientation: ListView.Horizontal
            snapMode: ListView.SnapOneItem
            highlightRangeMode: ListView.StrictlyEnforceRange
            preferredHighlightBegin: 0
            preferredHighlightEnd: width
            highlightMoveDuration: 250
            boundsBehavior: Flickable.StopAtBounds
            cacheBuffer: width
            interactive: page.pageCount > 1
            model: page.pageCount

            delegate: Item {
                id: pageItem

                readonly property int firstIndex: index * page.pageSize

                width: pager.width
                height: pager.height

                Repeater {
                    model: page.pageSize

                    delegate: AppTile {
                        readonly property int appIndex: pageItem.firstIndex + index

                        x: page.gridOffsetX + (index % page.columns) * page.cellWidth
                        y: page.gridOffsetY + Math.floor(index / page.columns) * page.cellHeight
                        width: page.cellWidth
                        height: page.cellHeight
                        pal: page.pal
                        app: appIndex < page.appCount ? page.appsModel.get(appIndex) : null
                        selected: appIndex === page.selectedIndex
                        onClicked: page.selectedIndex = appIndex
                    }
                }
            }
        }

        Column {
            anchors.centerIn: parent
            visible: page.appCount === 0
            spacing: Math.round(page.height * 0.02)

            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                text: "No Android apps found"
                color: page.pal.text
                font.family: page.pal.font
                font.pixelSize: Math.round(page.height * 0.06)
            }

            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                text: "Apps are listed from the \"Android\" collection"
                color: page.pal.text
                opacity: 0.6
                font.family: page.pal.font
                font.pixelSize: Math.round(page.height * 0.04)
            }
        }
    }

    Item {
        id: prevArrow
        anchors {
            left: parent.left
            top: viewport.top
            bottom: viewport.bottom
        }
        width: page.sideWidth
        visible: pager.currentIndex > 0

        Rectangle {
            anchors.centerIn: parent
            width: Math.round(parent.width * 0.78)
            height: width
            radius: width / 2
            color: page.pal.button
            opacity: prevArea.pressed ? 0.7 : 1.0

            Text {
                anchors.centerIn: parent
                text: "\uf053"
                font.family: page.pal.iconFont
                font.pixelSize: Math.round(parent.width * 0.42)
                color: page.pal.accent
            }
        }

        MouseArea {
            id: prevArea
            anchors.fill: parent
            onClicked: pager.currentIndex = Math.max(0, pager.currentIndex - 1)
        }
    }

    Item {
        id: nextArrow
        anchors {
            right: parent.right
            top: viewport.top
            bottom: viewport.bottom
        }
        width: page.sideWidth
        visible: pager.currentIndex < page.pageCount - 1

        Rectangle {
            anchors.centerIn: parent
            width: Math.round(parent.width * 0.78)
            height: width
            radius: width / 2
            color: page.pal.button
            opacity: nextArea.pressed ? 0.7 : 1.0

            Text {
                anchors.centerIn: parent
                text: "\uf054"
                font.family: page.pal.iconFont
                font.pixelSize: Math.round(parent.width * 0.42)
                color: page.pal.accent
            }
        }

        MouseArea {
            id: nextArea
            anchors.fill: parent
            onClicked: pager.currentIndex = Math.min(page.pageCount - 1, pager.currentIndex + 1)
        }
    }

    Row {
        id: dots
        anchors {
            horizontalCenter: parent.horizontalCenter
            bottom: footer.top
        }
        height: page.dotsHeight
        spacing: Math.round(page.height * 0.014)
        visible: page.pageCount > 1

        Repeater {
            model: page.pageCount

            delegate: Rectangle {
                anchors.verticalCenter: parent.verticalCenter
                width: Math.round(page.dotsHeight * 0.3)
                height: width
                radius: width / 2
                color: index === pager.currentIndex ? page.pal.accent : page.pal.button
            }
        }
    }

    Rectangle {
        id: footer
        anchors {
            left: parent.left
            right: parent.right
            bottom: parent.bottom
        }
        height: page.footerHeight
        color: page.pal.button

        Text {
            anchors {
                left: parent.left
                leftMargin: Math.round(page.width * 0.04)
                right: openButton.left
                rightMargin: Math.round(page.width * 0.03)
                verticalCenter: parent.verticalCenter
            }
            text: page.selectedApp ? page.selectedApp.title : "Tap an app to select it"
            color: page.pal.text
            opacity: page.selectedApp ? 1.0 : 0.6
            elide: Text.ElideRight
            font.family: page.pal.font
            font.pixelSize: Math.round(footer.height * 0.34)
        }

        Rectangle {
            id: openButton
            anchors {
                right: parent.right
                rightMargin: Math.round(page.width * 0.04)
                verticalCenter: parent.verticalCenter
            }
            width: Math.round(page.width * 0.26)
            height: Math.round(footer.height * 0.66)
            radius: height / 2
            color: page.pal.accent
            opacity: page.selectedApp ? (openArea.pressed ? 0.8 : 1.0) : 0.35

            Text {
                anchors.centerIn: parent
                text: "Open"
                color: "white"
                font.family: page.pal.font
                font.bold: true
                font.pixelSize: Math.round(parent.height * 0.44)
            }

            MouseArea {
                id: openArea
                anchors.fill: parent
                enabled: !!page.selectedApp
                onClicked: page.selectedApp.launch()
            }
        }
    }
}