import QtQuick
import QtQuick.Layouts

Window {
    id: barWindow
    width: 1280
    height: 28
    visible: false
    color: "transparent"

    // Reactive theme state (will be driven automatically by wallpaper/compositor later)
    property bool lightBackground: true
    property color fgColor: lightBackground ? "#141418" : "#FFFFFF"
    property color mutedFgColor: lightBackground ? "#2C2C34" : "#D8D8E0"
    property color shadowColor: lightBackground ? "#55FFFFFF" : "#88000000"

    RowLayout {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        anchors.leftMargin: 12
        anchors.rightMargin: 12
        spacing: 16

        Text {
            text: "✦ Dhruva"
            color: barWindow.fgColor
            font.bold: true
            font.pixelSize: 13
            style: Text.Raised
            styleColor: barWindow.shadowColor
            Layout.alignment: Qt.AlignBaseline
        }

        Text {
            text: "File"
            color: barWindow.mutedFgColor
            font.pixelSize: 13
            style: Text.Raised
            styleColor: barWindow.shadowColor
            Layout.alignment: Qt.AlignBaseline
        }

        Text {
            text: "Edit"
            color: barWindow.mutedFgColor
            font.pixelSize: 13
            style: Text.Raised
            styleColor: barWindow.shadowColor
            Layout.alignment: Qt.AlignBaseline
        }

        Text {
            text: "View"
            color: barWindow.mutedFgColor
            font.pixelSize: 13
            style: Text.Raised
            styleColor: barWindow.shadowColor
            Layout.alignment: Qt.AlignBaseline
        }

        Item { Layout.fillWidth: true }

        Text {
            id: clockText
            color: barWindow.fgColor
            font.pixelSize: 13
            style: Text.Raised
            styleColor: barWindow.shadowColor
            Layout.alignment: Qt.AlignBaseline
            text: Qt.formatDateTime(new Date(), "ddd MMM d  hh:mm AP")

            Timer {
                interval: 1000
                running: true
                repeat: true
                onTriggered: clockText.text = Qt.formatDateTime(new Date(), "ddd MMM d  hh:mm AP")
            }
        }
    }
}
