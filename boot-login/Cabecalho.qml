// Sistema XD Plans Linux — David Xavier
import QtQuick

Item {
    id: topo
    anchors.fill: parent

    // A arte 16:9 já contém uma marca central até 31% da altura.
    Rectangle {
        width: parent.width
        height: parent.height * 0.42
        gradient: Gradient {
            GradientStop { position: 0; color: "#060919" }
            GradientStop { position: 0.76; color: "#090d20" }
            GradientStop { position: 1; color: "#00090d20" }
        }
    }

    Image {
        anchors.left: parent.left
        anchors.leftMargin: topo.width * 0.025
        anchors.top: parent.top
        anchors.topMargin: topo.height * 0.04
        width: Math.min(topo.width * 0.18, topo.height * 0.34)
        height: width * 368 / 1132
        source: "xd-marca.png"
        fillMode: Image.PreserveAspectFit
        mipmap: true
    }

    Column {
        anchors.right: parent.right
        anchors.rightMargin: topo.width * 0.04
        anchors.top: parent.top
        anchors.topMargin: topo.height * 0.055
        width: topo.width * 0.25
        spacing: 8
        Text {
            width: parent.width
            horizontalAlignment: Text.AlignRight
            color: "#65dcff"
            font.bold: true
            font.pixelSize: Math.min(18, topo.width * 0.009)
            text: "PARA QUEM VAI DESENVOLVER AQUI"
        }
        Text {
            width: parent.width
            horizontalAlignment: Text.AlignRight
            color: "#f2f5ff"
            font.pixelSize: Math.min(28, topo.width * 0.013)
            text: "Deixe o código mais claro\npara quem vier depois."
        }
    }
}
