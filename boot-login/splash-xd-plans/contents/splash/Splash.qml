import QtQuick

Item {
    id: root
    property int stage

    Image {
        anchors.fill: parent
        source: "images/background.jpg"
        fillMode: Image.PreserveAspectCrop
    }

    Rectangle {
        id: track
        width: Math.min(parent.width * 0.32, 600)
        height: 6
        radius: 3
        color: "#33ffffff"
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: parent.height * 0.18

        Rectangle {
            id: bar
            height: parent.height
            radius: 3
            color: "#dc1e2d"
            width: parent.width * Math.min(1, Math.max(0, root.stage / 6))
            Behavior on width { NumberAnimation { duration: 300 } }
        }
    }
}
